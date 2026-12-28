package linuxsim

import (
	"bufio"
	"crypto/sha1"
	"encoding/base64"
	"encoding/binary"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net/http"
	"sort"
	"strings"
	"sync"
)

const wsGUID = "258EAFA5-E914-47DA-95CA-C5AB0DC85B11"

// WSHandler upgrades GET /api/terminal to a pure-Go RFC 6455 WebSocket connected directly
// to an interactive root/user shell inside the Sandbox (with readline, history, Tab completion,
// ANSI prompt, and built-in interactive nano editor).
func WSHandler(getSandbox func() (*Sandbox, string), allowed func() bool) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if allowed != nil && !allowed() {
			http.Error(w, "terminal locked: start a lab session first", http.StatusForbidden)
			return
		}
		if !strings.EqualFold(r.Header.Get("Upgrade"), "websocket") {
			http.Error(w, "websocket upgrade required", http.StatusBadRequest)
			return
		}
		key := r.Header.Get("Sec-WebSocket-Key")
		if key == "" {
			http.Error(w, "missing Sec-WebSocket-Key", http.StatusBadRequest)
			return
		}
		hj, ok := w.(http.Hijacker)
		if !ok {
			http.Error(w, "hijacking unsupported", http.StatusInternalServerError)
			return
		}
		conn, brw, err := hj.Hijack()
		if err != nil {
			return
		}
		defer conn.Close()

		accept := computeAccept(key)
		resp := "HTTP/1.1 101 Switching Protocols\r\n" +
			"Upgrade: websocket\r\n" +
			"Connection: Upgrade\r\n" +
			"Sec-WebSocket-Accept: " + accept + "\r\n\r\n"
		if _, err := conn.Write([]byte(resp)); err != nil {
			return
		}

		sb, startUser := getSandbox()
		if sb == nil {
			_ = writeFrame(conn, 0x1, []byte("\r\n[linux-forge] No active sandbox. Start a lab session first.\r\n"))
			return
		}
		sess := sb.NewSession(startUser)

		var mu sync.Mutex
		send := func(s string) {
			mu.Lock()
			defer mu.Unlock()
			_ = writeFrame(conn, 0x1, []byte(strings.ReplaceAll(s, "\n", "\r\n")))
		}

		prompt := func() string {
			cwd := sess.Cwd
			home := sess.Env["HOME"]
			if home != "" && strings.HasPrefix(cwd, home) {
				cwd = "~" + strings.TrimPrefix(cwd, home)
			}
			if sess.User == "root" {
				return fmt.Sprintf("\x1b[1;31m%s@%s\x1b[0m:\x1b[1;34m%s\x1b[0m# ", sess.User, sess.Hostname, cwd)
			}
			return fmt.Sprintf("\x1b[1;32m%s@%s\x1b[0m:\x1b[1;34m%s\x1b[0m$ ", sess.User, sess.Hostname, cwd)
		}

		// Welcome banner
		send(fmt.Sprintf("\x1b[1;36mlinux-forge\x1b[0m — %s (isolated root sandbox)\nHost: %s  |  User: %s  |  Type \x1b[1mhelp\x1b[0m or \x1b[1mman <cmd>\x1b[0m\n\n",
			sb.state.Distro, sess.Hostname, sess.User))
		send(prompt())

		line := make([]rune, 0, 128)
		cursor := 0
		histIdx := -1
		var savedLine string
		heredocDelim := ""
		var heredocBuf []string

		activePrompt := func() string {
			if heredocDelim != "" {
				return "> "
			}
			return prompt()
		}

		redrawLine := func() {
			p := activePrompt()
			moveLeft := len(line) - cursor
			out := "\r\x1b[K" + p + string(line)
			if moveLeft > 0 {
				out += fmt.Sprintf("\x1b[%dD", moveLeft)
			}
			send(out)
		}

		// Built-in interactive nano editor state
		inNano := false
		nanoFile := ""
		nanoBuf := []string{}
		nanoRow := 0
		nanoCol := 0
		nanoMsg := ""

		renderNano := func() {
			var b strings.Builder
			b.WriteString("\x1b[2J\x1b[H")
			b.WriteString(fmt.Sprintf("\x1b[7m  GNU nano 7.2              %-40s\x1b[0m\n", nanoFile))
			maxRows := 20
			for i := 0; i < maxRows; i++ {
				if i < len(nanoBuf) {
					b.WriteString(nanoBuf[i])
				}
				b.WriteString("\n")
			}
			if nanoMsg != "" {
				b.WriteString(fmt.Sprintf("\x1b[7m[ %s ]\x1b[0m\n", nanoMsg))
			} else {
				b.WriteString("\n")
			}
			b.WriteString("\x1b[7m^O\x1b[0m Save   \x1b[7m^X\x1b[0m Exit   \x1b[7m^K\x1b[0m Cut Line   (Arrows to move)")
			b.WriteString(fmt.Sprintf("\x1b[%d;%dH", nanoRow+2, nanoCol+1))
			send(b.String())
		}

		openNano := func(arg string) {
			if arg == "" {
				send("nano: missing filename\n" + prompt())
				return
			}
			vp := sess.resolveVPath(arg)
			nanoFile = vp
			nanoMsg = ""
			sb.mu.Lock()
			content, err := sb.readFileLocked(vp)
			sb.mu.Unlock()
			if err != nil {
				nanoBuf = []string{""}
				nanoMsg = "New File"
			} else {
				trimmed := strings.TrimSuffix(content, "\n")
				nanoBuf = strings.Split(trimmed, "\n")
				if len(nanoBuf) == 0 {
					nanoBuf = []string{""}
				}
			}
			nanoRow, nanoCol = 0, 0
			inNano = true
			renderNano()
		}

		handleNanoInput := func(data []byte) {
			s := string(data)
			switch {
			case s == "\x18": // Ctrl+X exit
				inNano = false
				send("\x1b[2J\x1b[H" + prompt())
				return
			case s == "\x0f": // Ctrl+O save
				sb.mu.Lock()
				err := sb.writeFileUserLocked(sess, nanoFile, strings.Join(nanoBuf, "\n")+"\n", false)
				_ = sb.saveLocked()
				sb.mu.Unlock()
				if err != nil {
					nanoMsg = "Error: " + err.Error()
				} else {
					nanoMsg = fmt.Sprintf("Wrote %d lines", len(nanoBuf))
				}
			case s == "\x0b": // Ctrl+K cut line
				if len(nanoBuf) > 1 {
					nanoBuf = append(nanoBuf[:nanoRow], nanoBuf[nanoRow+1:]...)
					if nanoRow >= len(nanoBuf) {
						nanoRow = len(nanoBuf) - 1
					}
				} else {
					nanoBuf[0] = ""
				}
				nanoCol = 0
			case s == "\x1b[A": // up
				if nanoRow > 0 {
					nanoRow--
					if nanoCol > len(nanoBuf[nanoRow]) {
						nanoCol = len(nanoBuf[nanoRow])
					}
				}
			case s == "\x1b[B": // down
				if nanoRow < len(nanoBuf)-1 {
					nanoRow++
					if nanoCol > len(nanoBuf[nanoRow]) {
						nanoCol = len(nanoBuf[nanoRow])
					}
				}
			case s == "\x1b[D": // left
				if nanoCol > 0 {
					nanoCol--
				}
			case s == "\x1b[C": // right
				if nanoCol < len(nanoBuf[nanoRow]) {
					nanoCol++
				}
			case s == "\r" || s == "\n":
				cur := nanoBuf[nanoRow]
				left, right := cur[:nanoCol], cur[nanoCol:]
				nanoBuf[nanoRow] = left
				nanoBuf = append(nanoBuf[:nanoRow+1], append([]string{right}, nanoBuf[nanoRow+1:]...)...)
				nanoRow++
				nanoCol = 0
			case s == "\x7f" || s == "\b":
				if nanoCol > 0 {
					cur := nanoBuf[nanoRow]
					nanoBuf[nanoRow] = cur[:nanoCol-1] + cur[nanoCol:]
					nanoCol--
				} else if nanoRow > 0 {
					prevLen := len(nanoBuf[nanoRow-1])
					nanoBuf[nanoRow-1] += nanoBuf[nanoRow]
					nanoBuf = append(nanoBuf[:nanoRow], nanoBuf[nanoRow+1:]...)
					nanoRow--
					nanoCol = prevLen
				}
			default:
				for _, r := range s {
					if r >= 32 && r != 127 {
						cur := nanoBuf[nanoRow]
						nanoBuf[nanoRow] = cur[:nanoCol] + string(r) + cur[nanoCol:]
						nanoCol++
					}
				}
			}
			renderNano()
		}

		// Tab completion helper
		complete := func() {
			txt := string(line[:cursor])
			parts := strings.Fields(txt)
			if len(parts) == 0 {
				return
			}
			last := parts[len(parts)-1]
			var matches []string
			if len(parts) == 1 && !strings.HasSuffix(txt, " ") && !strings.Contains(last, "/") {
				sb.mu.Lock()
				for k := range sb.builtins {
					if strings.HasPrefix(k, last) {
						matches = append(matches, k)
					}
				}
				sb.mu.Unlock()
			} else {
				dir := sess.Cwd
				prefix := last
				if idx := strings.LastIndex(last, "/"); idx >= 0 {
					dir = sess.resolveVPath(last[:idx+1])
					prefix = last[idx+1:]
				}
				sb.mu.Lock()
				names, _ := sb.listDirLocked(dir)
				sb.mu.Unlock()
				for _, n := range names {
					if strings.HasPrefix(n, prefix) {
						matches = append(matches, n)
					}
				}
			}
			sort.Strings(matches)
			if len(matches) == 1 {
				add := strings.TrimPrefix(matches[0], last[strings.LastIndex(last, "/")+1:])
				radd := []rune(add)
				line = append(line[:cursor], append(radd, line[cursor:]...)...)
				cursor += len(radd)
				redrawLine()
			} else if len(matches) > 1 {
				send("\n" + strings.Join(matches, "  ") + "\n")
				redrawLine()
			}
		}

		for {
			op, data, err := readFrame(brw.Reader)
			if err != nil {
				break
			}
			switch op {
			case 0x8:
				mu.Lock()
				_ = writeFrame(conn, 0x8, nil)
				mu.Unlock()
				return
			case 0x9:
				mu.Lock()
				_ = writeFrame(conn, 0xA, data)
				mu.Unlock()
			case 0x1, 0x2:
				if len(data) > 0 && data[0] == '{' {
					var ctrl struct {
						Type string `json:"type"`
					}
					if json.Unmarshal(data, &ctrl) == nil && ctrl.Type == "resize" {
						continue
					}
				}
				if inNano {
					handleNanoInput(data)
					continue
				}
				s := strings.ReplaceAll(string(data), "\r\n", "\n")
				// Arrow keys & special escape sequences
				if s == "\x1b[A" { // Up history
					sb.mu.Lock()
					hist := sb.state.History
					sb.mu.Unlock()
					if len(hist) > 0 {
						if histIdx == -1 {
							savedLine = string(line)
							histIdx = len(hist) - 1
						} else if histIdx > 0 {
							histIdx--
						}
						line = []rune(hist[histIdx])
						cursor = len(line)
						redrawLine()
					}
					continue
				}
				if s == "\x1b[B" { // Down history
					sb.mu.Lock()
					hist := sb.state.History
					sb.mu.Unlock()
					if histIdx >= 0 {
						histIdx++
						if histIdx >= len(hist) {
							histIdx = -1
							line = []rune(savedLine)
						} else {
							line = []rune(hist[histIdx])
						}
						cursor = len(line)
						redrawLine()
					}
					continue
				}
				if s == "\x1b[D" {
					if cursor > 0 {
						cursor--
						send("\x1b[D")
					}
					continue
				}
				if s == "\x1b[C" {
					if cursor < len(line) {
						cursor++
						send("\x1b[C")
					}
					continue
				}

				for _, ch := range s {
					switch ch {
					case '\r', '\n':
						cmdStr := string(line)
						send("\n")
						line = line[:0]
						cursor = 0
						histIdx = -1

						// If collecting a multi-line heredoc (e.g. cat <<'EOF' > file ... EOF)
						if heredocDelim != "" {
							heredocBuf = append(heredocBuf, cmdStr)
							if strings.TrimSpace(cmdStr) == heredocDelim {
								fullCmd := strings.Join(heredocBuf, "\n")
								heredocDelim = ""
								heredocBuf = nil
								o, e, _ := sb.Exec(sess, fullCmd)
								if o != "" {
									send(o)
								}
								if e != "" {
									send("\x1b[31m" + e + "\x1b[0m")
								}
							}
							send(activePrompt())
							break
						}

						trimmed := strings.TrimSpace(cmdStr)
						if trimmed != "" {
							sb.mu.Lock()
							sb.state.History = append(sb.state.History, trimmed)
							if len(sb.state.History) > 200 {
								sb.state.History = sb.state.History[len(sb.state.History)-200:]
							}
							sb.mu.Unlock()
						}
						// Detect start of a heredoc so pasted multi-line blocks execute atomically
						if delim := detectHeredocDelim(trimmed); delim != "" {
							heredocDelim = delim
							heredocBuf = []string{trimmed}
							send(activePrompt())
							break
						}
						// Intercept interactive editors
						if fields := strings.Fields(trimmed); len(fields) > 0 && (fields[0] == "nano" || fields[0] == "vi" || fields[0] == "vim") {
							target := ""
							if len(fields) > 1 {
								target = fields[1]
							}
							openNano(target)
							break
						}
						if trimmed == "reset-lab" {
							_ = sb.Reset(sess.Hostname)
							sess = sb.NewSession(startUser)
							send("Sandbox reset to clean baseline.\n")
						} else if trimmed != "" {
							o, e, _ := sb.Exec(sess, trimmed)
							if o != "" {
								send(o)
							}
							if e != "" {
								send("\x1b[31m" + e + "\x1b[0m")
							}
						}
						send(activePrompt())
					case '\t':
						complete()
					case 0x03: // Ctrl+C
						line = line[:0]
						cursor = 0
						heredocDelim = ""
						heredocBuf = nil
						send("^C\n" + activePrompt())
					case 0x0c: // Ctrl+L
						send("\x1b[2J\x1b[H")
						redrawLine()
					case 0x01: // Ctrl+A
						cursor = 0
						redrawLine()
					case 0x05: // Ctrl+E
						cursor = len(line)
						redrawLine()
					case 0x15: // Ctrl+U
						line = line[cursor:]
						cursor = 0
						redrawLine()
					case 0x04: // Ctrl+D
						if len(line) == 0 {
							o, _, _ := sb.Exec(sess, "exit")
							send(o + prompt())
						}
					case 0x7f, 0x08: // Backspace
						if cursor > 0 {
							line = append(line[:cursor-1], line[cursor:]...)
							cursor--
							redrawLine()
						}
					default:
						if ch >= 32 && ch != 127 {
							line = append(line[:cursor], append([]rune{ch}, line[cursor:]...)...)
							cursor++
							if cursor == len(line) {
								send(string(ch))
							} else {
								redrawLine()
							}
						}
					}
				}
			}
		}
	})
}

func detectHeredocDelim(line string) string {
	idx := strings.Index(line, "<<")
	if idx < 0 {
		return ""
	}
	// Ignore <<< here-strings
	if idx+2 < len(line) && line[idx+2] == '<' {
		return ""
	}
	after := strings.TrimSpace(line[idx+2:])
	if after == "" {
		return ""
	}
	tok := strings.Fields(after)[0]
	tok = strings.TrimPrefix(tok, "-")
	if (strings.HasPrefix(tok, "'") && strings.HasSuffix(tok, "'")) || (strings.HasPrefix(tok, "\"") && strings.HasSuffix(tok, "\"")) {
		if len(tok) >= 2 {
			tok = tok[1 : len(tok)-1]
		}
	}
	return strings.TrimSpace(tok)
}

func computeAccept(key string) string {
	h := sha1.New()
	_, _ = io.WriteString(h, key+wsGUID)
	return base64.StdEncoding.EncodeToString(h.Sum(nil))
}

func readFrame(r *bufio.Reader) (byte, []byte, error) {
	hdr := make([]byte, 2)
	if _, err := io.ReadFull(r, hdr); err != nil {
		return 0, nil, err
	}
	opcode := hdr[0] & 0x0F
	masked := (hdr[1] & 0x80) != 0
	length := uint64(hdr[1] & 0x7F)
	switch length {
	case 126:
		ext := make([]byte, 2)
		if _, err := io.ReadFull(r, ext); err != nil {
			return 0, nil, err
		}
		length = uint64(binary.BigEndian.Uint16(ext))
	case 127:
		ext := make([]byte, 8)
		if _, err := io.ReadFull(r, ext); err != nil {
			return 0, nil, err
		}
		length = binary.BigEndian.Uint64(ext)
	}
	if length > 1<<20 {
		return 0, nil, errors.New("frame too large")
	}
	var mask [4]byte
	if masked {
		if _, err := io.ReadFull(r, mask[:]); err != nil {
			return 0, nil, err
		}
	}
	payload := make([]byte, length)
	if _, err := io.ReadFull(r, payload); err != nil {
		return 0, nil, err
	}
	if masked {
		for i := range payload {
			payload[i] ^= mask[i%4]
		}
	}
	return opcode, payload, nil
}

func writeFrame(w io.Writer, opcode byte, payload []byte) error {
	var hdr [10]byte
	hdr[0] = 0x80 | opcode
	n := 2
	l := len(payload)
	switch {
	case l < 126:
		hdr[1] = byte(l)
	case l <= 65535:
		hdr[1] = 126
		binary.BigEndian.PutUint16(hdr[2:4], uint16(l))
		n = 4
	default:
		hdr[1] = 127
		binary.BigEndian.PutUint64(hdr[2:10], uint64(l))
		n = 10
	}
	if _, err := w.Write(hdr[:n]); err != nil {
		return err
	}
	if l > 0 {
		_, err := w.Write(payload)
		return err
	}
	return nil
}
