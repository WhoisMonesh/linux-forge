package server

import (
	"bufio"
	"crypto/sha1"
	"encoding/base64"
	"encoding/binary"
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"os/exec"
	"strings"
	"sync"
)

const (
	defaultLabContainer = "linux-forge-lab-node"
	containerWSGUID     = "258EAFA5-E914-47DA-95CA-C5AB0DC85B11"
)

func containerExecArgs(engine, containerName string) []string {
	if containerName == "" {
		containerName = defaultLabContainer
	}
	return []string{engine, "exec", "-it", containerName, "/bin/bash", "-l"}
}

func detectRunningLabContainer() (engine string, running bool) {
	for _, bin := range []string{"docker", "podman", "container"} {
		if _, err := exec.LookPath(bin); err != nil {
			continue
		}
		var out []byte
		var err error
		if bin == "container" {
			out, err = exec.Command(bin, "ls", "--format", "{{.Name}}").Output()
		} else {
			out, err = exec.Command(bin, "ps", "--filter", "name="+defaultLabContainer, "--format", "{{.Names}}").Output()
		}
		if err == nil && strings.Contains(string(out), defaultLabContainer) {
			return bin, true
		}
	}
	return "", false
}

func computeWSAccept(key string) string {
	h := sha1.New()
	_, _ = h.Write([]byte(key + containerWSGUID))
	return base64.StdEncoding.EncodeToString(h.Sum(nil))
}

func writeWSFrame(w io.Writer, opcode byte, payload []byte) error {
	hdr := []byte{0x80 | opcode}
	n := len(payload)
	switch {
	case n < 126:
		hdr = append(hdr, byte(n))
	case n <= 65535:
		hdr = append(hdr, 126, byte(n>>8), byte(n))
	default:
		b := make([]byte, 8)
		binary.BigEndian.PutUint64(b, uint64(n))
		hdr = append(hdr, 127)
		hdr = append(hdr, b...)
	}
	if _, err := w.Write(hdr); err != nil {
		return err
	}
	_, err := w.Write(payload)
	return err
}

func readWSFrame(r *bufio.Reader) (byte, []byte, error) {
	hdr := make([]byte, 2)
	if _, err := io.ReadFull(r, hdr); err != nil {
		return 0, nil, err
	}
	op := hdr[0] & 0x0f
	masked := (hdr[1] & 0x80) != 0
	length := int64(hdr[1] & 0x7f)
	switch length {
	case 126:
		b := make([]byte, 2)
		if _, err := io.ReadFull(r, b); err != nil {
			return 0, nil, err
		}
		length = int64(binary.BigEndian.Uint16(b))
	case 127:
		b := make([]byte, 8)
		if _, err := io.ReadFull(r, b); err != nil {
			return 0, nil, err
		}
		length = int64(binary.BigEndian.Uint64(b))
	}
	if length > 2*1024*1024 {
		return 0, nil, fmt.Errorf("frame too large: %d", length)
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
	return op, payload, nil
}

// serveContainerWS attaches the browser xterm.js WebSocket directly to a real container PTY
// using python3's stdlib pty module (zero external Go dependencies).
func serveContainerWS(w http.ResponseWriter, r *http.Request, engine string) {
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

	resp := "HTTP/1.1 101 Switching Protocols\r\n" +
		"Upgrade: websocket\r\n" +
		"Connection: Upgrade\r\n" +
		"Sec-WebSocket-Accept: " + computeWSAccept(key) + "\r\n\r\n"
	if _, err := conn.Write([]byte(resp)); err != nil {
		return
	}

	var mu sync.Mutex
	sendText := func(b []byte) {
		mu.Lock()
		defer mu.Unlock()
		_ = writeWSFrame(conn, 0x1, b)
	}

	execCmd := containerExecArgs(engine, defaultLabContainer)
	pyScript := "import pty,sys; sys.exit(pty.spawn(sys.argv[1:]))"
	args := append([]string{"-c", pyScript}, execCmd...)
	cmd := exec.Command("python3", args...)
	stdin, err := cmd.StdinPipe()
	if err != nil {
		sendText([]byte(fmt.Sprintf("\r\n[linux-forge] failed opening container stdin: %v\r\n", err)))
		return
	}
	stdout, err := cmd.StdoutPipe()
	if err != nil {
		sendText([]byte(fmt.Sprintf("\r\n[linux-forge] failed opening container stdout: %v\r\n", err)))
		return
	}
	cmd.Stderr = cmd.Stdout
	if err := cmd.Start(); err != nil {
		sendText([]byte(fmt.Sprintf("\r\n[linux-forge] failed starting %s exec PTY: %v\r\n", engine, err)))
		return
	}
	defer func() {
		_ = cmd.Process.Kill()
		_ = cmd.Wait()
	}()

	sendText([]byte(fmt.Sprintf("\x1b[1;32m[linux-forge]\x1b[0m Connected to REAL Ubuntu container (%s via %s)\r\n\r\n", defaultLabContainer, engine)))

	go func() {
		buf := make([]byte, 4096)
		for {
			n, rerr := stdout.Read(buf)
			if n > 0 {
				sendText(buf[:n])
			}
			if rerr != nil {
				return
			}
		}
	}()

	for {
		op, payload, err := readWSFrame(brw.Reader)
		if err != nil {
			return
		}
		switch op {
		case 0x8: // close
			return
		case 0x9: // ping -> pong
			mu.Lock()
			_ = writeWSFrame(conn, 0xA, payload)
			mu.Unlock()
		case 0x1, 0x2:
			// Ignore JSON resize messages cleanly for python pty wrapper
			if len(payload) > 0 && payload[0] == '{' {
				var msg struct {
					Type string `json:"type"`
				}
				if json.Unmarshal(payload, &msg) == nil && msg.Type == "resize" {
					continue
				}
			}
			_, _ = stdin.Write(payload)
		}
	}
}
