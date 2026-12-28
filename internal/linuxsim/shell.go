package linuxsim

import (
	"bytes"
	"fmt"
	"path"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"time"
)

type cmdCtx struct {
	sb      *Sandbox
	session *ShellSession
	stdin   string
	stdout  *bytes.Buffer
	stderr  *bytes.Buffer
	exit    int
}

type cmdFunc func(c *cmdCtx, args []string)

// Exec runs a full shell command line (supports &&, ||, ;, |, redirections, heredocs, $(...), vars, quotes).
func (sb *Sandbox) Exec(s *ShellSession, input string) (stdout, stderr string, exitCode int) {
	sb.mu.Lock()
	defer sb.mu.Unlock()
	defer func() { _ = sb.saveLocked() }()
	stdout, stderr, exitCode = sb.execLinesLocked(s, input)
	cmd := strings.TrimSpace(strings.ReplaceAll(input, "\r\n", " "))
	if cmd != "" && len(cmd) <= 240 && !strings.Contains(cmd, "\n") {
		user := "root"
		cwd := "/"
		if s != nil {
			user = s.User
			cwd = s.Cwd
		}
		sb.state.AuditLog = append(sb.state.AuditLog, AuditEntry{
			Time:     time.Now().UTC().Format("15:04:05"),
			User:     user,
			Cwd:      cwd,
			Command:  cmd,
			ExitCode: exitCode,
		})
		if len(sb.state.AuditLog) > 100 {
			sb.state.AuditLog = sb.state.AuditLog[len(sb.state.AuditLog)-100:]
		}
	}
	return stdout, stderr, exitCode
}

func (sb *Sandbox) execLinesLocked(s *ShellSession, input string) (string, string, int) {
	input = strings.ReplaceAll(input, "\r\n", "\n")
	if strings.TrimSpace(input) == "" {
		return "", "", s.LastExit
	}
	lines := strings.Split(input, "\n")
	var outAll, errAll strings.Builder
	exit := 0

	for i := 0; i < len(lines); i++ {
		rawLine := lines[i]
		trimmed := strings.TrimSpace(rawLine)
		if trimmed == "" || strings.HasPrefix(trimmed, "#") {
			continue
		}

		// Handle heredoc on single line like: cat << 'EOF' > /tmp/file
		if idx := strings.Index(rawLine, "<<"); idx >= 0 {
			after := strings.TrimSpace(rawLine[idx+2:])
			delim := ""
			expand := true
			rest := ""
			if after != "" {
				fields := strings.Fields(after)
				d := fields[0]
				if (strings.HasPrefix(d, "'") && strings.HasSuffix(d, "'")) || (strings.HasPrefix(d, "\"") && strings.HasSuffix(d, "\"")) {
					delim = d[1 : len(d)-1]
					expand = false
				} else {
					delim = strings.TrimPrefix(d, "-")
				}
				if len(fields) > 1 {
					rest = strings.Join(fields[1:], " ")
				}
			}
			if delim != "" {
				var body []string
				i++
				for i < len(lines) {
					if strings.TrimSpace(lines[i]) == delim {
						break
					}
					ln := lines[i]
					if expand {
						ln = sb.expandVarsLocked(s, ln)
					}
					body = append(body, ln)
					i++
				}
				cmdLine := strings.TrimSpace(rawLine[:idx])
				if rest != "" {
					cmdLine += " " + rest
				}
				o, e, code := sb.execChainLocked(s, cmdLine, strings.Join(body, "\n")+"\n")
				outAll.WriteString(o)
				errAll.WriteString(e)
				exit = code
				s.LastExit = code
				continue
			}
		}

		// Handle multi-line for ... do ... done
		if strings.HasPrefix(trimmed, "for ") && strings.Contains(trimmed, " in ") {
			var block []string
			block = append(block, trimmed)
			for !strings.HasSuffix(strings.TrimSpace(block[len(block)-1]), "done") && i+1 < len(lines) {
				i++
				block = append(block, strings.TrimSpace(lines[i]))
			}
			o, e, code := sb.execForLoopLocked(s, strings.Join(block, "; "))
			outAll.WriteString(o)
			errAll.WriteString(e)
			exit = code
			s.LastExit = code
			continue
		}

		// Handle multi-line if ... then ... else ... fi
		if strings.HasPrefix(trimmed, "if ") {
			var block []string
			block = append(block, trimmed)
			for strings.TrimSpace(block[len(block)-1]) != "fi" && !strings.HasSuffix(strings.TrimSpace(block[len(block)-1]), " fi") && i+1 < len(lines) {
				i++
				block = append(block, strings.TrimSpace(lines[i]))
			}
			o, e, code := sb.execIfBlockLocked(s, strings.Join(block, "\n"))
			outAll.WriteString(o)
			errAll.WriteString(e)
			exit = code
			s.LastExit = code
			continue
		}

		o, e, code := sb.execChainLocked(s, rawLine, "")
		outAll.WriteString(o)
		errAll.WriteString(e)
		exit = code
		s.LastExit = code
	}
	return outAll.String(), errAll.String(), exit
}

func (sb *Sandbox) execForLoopLocked(s *ShellSession, stmt string) (string, string, int) {
	re := regexp.MustCompile(`^for\s+([A-Za-z_][A-Za-z0-9_]*)\s+in\s+(.*?);?\s*do;?\s*(.*?);?\s*done$`)
	m := re.FindStringSubmatch(strings.TrimSpace(stmt))
	if m == nil {
		return "", "bash: syntax error near unexpected token `for'\n", 2
	}
	varName := m[1]
	itemsRaw := sb.expandVarsLocked(s, m[2])
	items := sb.tokenizeAndGlobLocked(s, itemsRaw)
	body := strings.ReplaceAll(m[3], "; ", "\n")
	var out, errb strings.Builder
	exit := 0
	for _, it := range items {
		s.Env[varName] = it
		o, e, code := sb.execLinesLocked(s, body)
		out.WriteString(o)
		errb.WriteString(e)
		exit = code
	}
	return out.String(), errb.String(), exit
}

func (sb *Sandbox) execIfBlockLocked(s *ShellSession, block string) (string, string, int) {
	flat := strings.ReplaceAll(block, "\n", "; ")
	re := regexp.MustCompile(`(?s)^if\s+(.*?);?\s*then;?\s*(.*?)(?:;?\s*else;?\s*(.*?))?;?\s*fi$`)
	m := re.FindStringSubmatch(strings.TrimSpace(flat))
	if m == nil {
		return "", "bash: syntax error near unexpected token `if'\n", 2
	}
	cond := strings.TrimSpace(m[1])
	thenBody := strings.ReplaceAll(strings.TrimSpace(m[2]), "; ", "\n")
	elseBody := strings.ReplaceAll(strings.TrimSpace(m[3]), "; ", "\n")
	_, _, code := sb.execChainLocked(s, cond, "")
	if code == 0 {
		return sb.execLinesLocked(s, thenBody)
	}
	if elseBody != "" {
		return sb.execLinesLocked(s, elseBody)
	}
	return "", "", 0
}

type chainSeg struct {
	cmd string
	op  string // "" | "&&" | "||" | ";"
}

func splitChain(line string) []chainSeg {
	var segs []chainSeg
	var cur strings.Builder
	inS, inD, esc := false, false, false
	flush := func(op string) {
		t := strings.TrimSpace(cur.String())
		if t != "" {
			segs = append(segs, chainSeg{cmd: t, op: op})
		}
		cur.Reset()
	}
	for i := 0; i < len(line); i++ {
		ch := line[i]
		if esc {
			cur.WriteByte(ch)
			esc = false
			continue
		}
		if ch == '\\' && !inS {
			cur.WriteByte(ch)
			esc = true
			continue
		}
		if ch == '\'' && !inD {
			inS = !inS
			cur.WriteByte(ch)
			continue
		}
		if ch == '"' && !inS {
			inD = !inD
			cur.WriteByte(ch)
			continue
		}
		if !inS && !inD {
			if ch == '#' && (cur.Len() == 0 || line[i-1] == ' ' || line[i-1] == '\t') {
				break
			}
			if ch == ';' {
				flush(";")
				continue
			}
			if ch == '&' && i+1 < len(line) && line[i+1] == '&' {
				flush("&&")
				i++
				continue
			}
			if ch == '|' && i+1 < len(line) && line[i+1] == '|' {
				flush("||")
				i++
				continue
			}
		}
		cur.WriteByte(ch)
	}
	flush("")
	return segs
}

func splitPipe(cmd string) []string {
	var parts []string
	var cur strings.Builder
	inS, inD, esc := false, false, false
	for i := 0; i < len(cmd); i++ {
		ch := cmd[i]
		if esc {
			cur.WriteByte(ch)
			esc = false
			continue
		}
		if ch == '\\' && !inS {
			cur.WriteByte(ch)
			esc = true
			continue
		}
		if ch == '\'' && !inD {
			inS = !inS
			cur.WriteByte(ch)
			continue
		}
		if ch == '"' && !inS {
			inD = !inD
			cur.WriteByte(ch)
			continue
		}
		if !inS && !inD && ch == '|' {
			parts = append(parts, strings.TrimSpace(cur.String()))
			cur.Reset()
			continue
		}
		cur.WriteByte(ch)
	}
	parts = append(parts, strings.TrimSpace(cur.String()))
	return parts
}

func (sb *Sandbox) execChainLocked(s *ShellSession, line, initialStdin string) (string, string, int) {
	segs := splitChain(line)
	var outAll, errAll strings.Builder
	lastExit := 0
	prevOp := ""
	for i, seg := range segs {
		if prevOp == "&&" && lastExit != 0 {
			prevOp = seg.op
			continue
		}
		if prevOp == "||" && lastExit == 0 {
			prevOp = seg.op
			continue
		}
		in := ""
		if i == 0 {
			in = initialStdin
		}
		o, e, code := sb.execPipelineLocked(s, seg.cmd, in)
		outAll.WriteString(o)
		errAll.WriteString(e)
		lastExit = code
		s.LastExit = code
		prevOp = seg.op
	}
	return outAll.String(), errAll.String(), lastExit
}

func (sb *Sandbox) execPipelineLocked(s *ShellSession, cmd, initialStdin string) (string, string, int) {
	stages := splitPipe(cmd)
	stdin := initialStdin
	var errAll strings.Builder
	exit := 0
	for _, st := range stages {
		if st == "" {
			continue
		}
		o, e, code := sb.execSimpleLocked(s, st, stdin)
		stdin = o
		errAll.WriteString(e)
		exit = code
	}
	return stdin, errAll.String(), exit
}

func (sb *Sandbox) expandCmdSubstLocked(s *ShellSession, text string) string {
	for i := 0; i < 8; i++ {
		start := strings.Index(text, "$(")
		if start < 0 {
			break
		}
		depth := 0
		end := -1
		for j := start + 2; j < len(text); j++ {
			if text[j] == '(' {
				depth++
			} else if text[j] == ')' {
				if depth == 0 {
					end = j
					break
				}
				depth--
			}
		}
		if end < 0 {
			break
		}
		inner := text[start+2 : end]
		out, _, _ := sb.execChainLocked(s, inner, "")
		out = strings.TrimRight(out, "\n")
		text = text[:start] + out + text[end+1:]
	}
	return text
}

var varRe = regexp.MustCompile(`\$\{([A-Za-z_][A-Za-z0-9_]*)\}|\$([A-Za-z_][A-Za-z0-9_]*|\?)`)

func (sb *Sandbox) expandVarsLocked(s *ShellSession, text string) string {
	text = sb.expandCmdSubstLocked(s, text)
	return varRe.ReplaceAllStringFunc(text, func(m string) string {
		key := strings.TrimPrefix(m, "$")
		if strings.HasPrefix(key, "{") && strings.HasSuffix(key, "}") {
			key = key[1 : len(key)-1]
		}
		if key == "?" {
			return strconv.Itoa(s.LastExit)
		}
		return s.Env[key]
	})
}

func (sb *Sandbox) tokenizeLocked(s *ShellSession, line string) []string {
	var tokens []string
	var cur strings.Builder
	inS, inD, esc, hasTok := false, false, false, false
	flush := func() {
		if hasTok || cur.Len() > 0 {
			tokens = append(tokens, cur.String())
			cur.Reset()
			hasTok = false
		}
	}
	for i := 0; i < len(line); i++ {
		ch := line[i]
		if esc {
			cur.WriteByte(ch)
			esc = false
			hasTok = true
			continue
		}
		if ch == '\\' && !inS {
			esc = true
			hasTok = true
			continue
		}
		if ch == '\'' && !inD {
			inS = !inS
			hasTok = true
			continue
		}
		if ch == '"' && !inS {
			inD = !inD
			hasTok = true
			continue
		}
		if !inS && !inD && (ch == ' ' || ch == '\t') {
			flush()
			continue
		}
		// Command substitution inside double quotes or bare
		if !inS && ch == '$' && i+1 < len(line) && line[i+1] == '(' {
			depth := 0
			end := -1
			for j := i + 2; j < len(line); j++ {
				if line[j] == '(' {
					depth++
				} else if line[j] == ')' {
					if depth == 0 {
						end = j
						break
					}
					depth--
				}
			}
			if end > 0 {
				out, _, _ := sb.execChainLocked(s, line[i+2:end], "")
				cur.WriteString(strings.TrimRight(out, "\n"))
				i = end
				hasTok = true
				continue
			}
		}
		if !inS && ch == '$' && i+1 < len(line) {
			rest := line[i:]
			if loc := varRe.FindStringIndex(rest); loc != nil && loc[0] == 0 {
				tok := rest[:loc[1]]
				cur.WriteString(sb.expandVarsLocked(s, tok))
				i += loc[1] - 1
				hasTok = true
				continue
			}
		}
		// Separate redirection tokens if unquoted
		if !inS && !inD && (ch == '>' || ch == '<') {
			// Check for 2>&1, 2>>, 2>
			if ch == '>' && cur.Len() == 1 && cur.String() == "2" {
				cur.Reset()
				if i+2 < len(line) && line[i+1] == '&' && line[i+2] == '1' {
					tokens = append(tokens, "2>&1")
					i += 2
				} else if i+1 < len(line) && line[i+1] == '>' {
					tokens = append(tokens, "2>>")
					i++
				} else {
					tokens = append(tokens, "2>")
				}
				hasTok = false
				continue
			}
			flush()
			if ch == '>' && i+1 < len(line) && line[i+1] == '>' {
				tokens = append(tokens, ">>")
				i++
			} else {
				tokens = append(tokens, string(ch))
			}
			continue
		}
		cur.WriteByte(ch)
		hasTok = true
	}
	flush()
	return tokens
}

func (sb *Sandbox) tokenizeAndGlobLocked(s *ShellSession, line string) []string {
	raw := sb.tokenizeLocked(s, line)
	var out []string
	for _, tok := range raw {
		if (strings.Contains(tok, "*") || strings.Contains(tok, "?")) && !strings.HasPrefix(tok, "-") {
			matches := sb.expandGlobLocked(s, tok)
			if len(matches) > 0 {
				out = append(out, matches...)
				continue
			}
		}
		out = append(out, tok)
	}
	return out
}

func (sb *Sandbox) expandGlobLocked(s *ShellSession, pattern string) []string {
	isAbs := strings.HasPrefix(pattern, "/")
	full := pattern
	if !isAbs {
		full = path.Join(s.Cwd, pattern)
	}
	dir := path.Dir(full)
	basePat := path.Base(full)
	names, err := sb.listDirLocked(dir)
	if err != nil {
		return nil
	}
	var out []string
	for _, n := range names {
		if strings.HasPrefix(n, ".") && !strings.HasPrefix(basePat, ".") {
			continue
		}
		if ok, _ := filepath.Match(basePat, n); ok {
			if isAbs {
				out = append(out, path.Join(dir, n))
			} else {
				out = append(out, n)
			}
		}
	}
	sort.Strings(out)
	return out
}

var envAssignRe = regexp.MustCompile(`^([A-Za-z_][A-Za-z0-9_]*)=(.*)$`)

func (sb *Sandbox) execSimpleLocked(s *ShellSession, raw, stdin string) (string, string, int) {
	toks := sb.tokenizeLocked(s, raw)
	if len(toks) == 0 {
		return "", "", 0
	}

	// Parse redirections
	var args []string
	outFile, errFile, inFile := "", "", ""
	outAppend, errAppend, errToOut := false, false, false
	for i := 0; i < len(toks); i++ {
		switch toks[i] {
		case ">":
			if i+1 < len(toks) {
				outFile = toks[i+1]
				outAppend = false
				i++
			}
		case ">>":
			if i+1 < len(toks) {
				outFile = toks[i+1]
				outAppend = true
				i++
			}
		case "2>":
			if i+1 < len(toks) {
				errFile = toks[i+1]
				errAppend = false
				i++
			}
		case "2>>":
			if i+1 < len(toks) {
				errFile = toks[i+1]
				errAppend = true
				i++
			}
		case "2>&1":
			errToOut = true
		case "<":
			if i+1 < len(toks) {
				inFile = toks[i+1]
				i++
			}
		default:
			args = append(args, toks[i])
		}
	}

	if inFile != "" {
		content, err := sb.readFileLocked(s.resolveVPath(inFile))
		if err != nil {
			return "", "bash: " + err.Error() + "\n", 1
		}
		stdin = content
	}

	// Handle leading VAR=val assignments
	for len(args) > 0 {
		m := envAssignRe.FindStringSubmatch(args[0])
		if m == nil {
			break
		}
		s.Env[m[1]] = m[2]
		args = args[1:]
	}
	if len(args) == 0 {
		return "", "", 0
	}

	// Alias expansion
	if al, ok := s.Aliases[args[0]]; ok {
		expanded := sb.tokenizeLocked(s, al)
		args = append(expanded, args[1:]...)
	}

	name := args[0]
	cmdArgs := args[1:]

	// Glob expansion for non-regex commands
	if name != "grep" && name != "egrep" && name != "sed" && name != "awk" && name != "find" && name != "echo" && name != "ufw" {
		var expanded []string
		for _, a := range cmdArgs {
			if (strings.Contains(a, "*") || strings.Contains(a, "?")) && !strings.HasPrefix(a, "-") && !strings.Contains(a, "=") {
				if m := sb.expandGlobLocked(s, a); len(m) > 0 {
					expanded = append(expanded, m...)
					continue
				}
			}
			expanded = append(expanded, a)
		}
		cmdArgs = expanded
	}

	c := &cmdCtx{
		sb:      sb,
		session: s,
		stdin:   stdin,
		stdout:  &bytes.Buffer{},
		stderr:  &bytes.Buffer{},
	}

	if fn, ok := sb.builtins[name]; ok {
		fn(c, cmdArgs)
	} else if name == "bash" || name == "sh" {
		sb.cmdBash(c, cmdArgs)
	} else if strings.HasPrefix(name, "./") || strings.HasPrefix(name, "/") {
		// Try executing a script file in the sandbox
		vp := s.resolveVPath(name)
		if sb.existsLocked(vp) && !sb.isDirLocked(vp) {
			m, ok := sb.state.Meta[vp]
			if ok && m.Mode&0o111 == 0 && s.User != "root" {
				fmt.Fprintf(c.stderr, "bash: %s: Permission denied\n", name)
				c.exit = 126
			} else {
				script, err := sb.readFileLocked(vp)
				if err != nil {
					fmt.Fprintf(c.stderr, "bash: %s\n", err)
					c.exit = 127
				} else {
					sb.runScriptLocked(c, script, cmdArgs)
				}
			}
		} else {
			fmt.Fprintf(c.stderr, "bash: %s: No such file or directory\n", name)
			c.exit = 127
		}
	} else if sb.runInstalledPkgLocked(c, name, cmdArgs) {
		// Handled by an installed package binary (e.g. tmux, htop, tree, fail2ban-client, rsync, certbot).
	} else {
		fmt.Fprintf(c.stderr, "bash: %s: command not found\n", name)
		c.exit = 127
	}

	outStr := c.stdout.String()
	errStr := c.stderr.String()
	if errToOut {
		outStr += errStr
		errStr = ""
	}
	if outFile != "" && outFile != "/dev/null" {
		if err := sb.writeFileUserLocked(s, s.resolveVPath(outFile), outStr, outAppend); err != nil {
			errStr += "bash: " + err.Error() + "\n"
			if c.exit == 0 {
				c.exit = 1
			}
		}
		outStr = ""
	} else if outFile == "/dev/null" {
		outStr = ""
	}
	if errFile != "" && errFile != "/dev/null" {
		if err := sb.writeFileUserLocked(s, s.resolveVPath(errFile), errStr, errAppend); err != nil {
			errStr += "bash: " + err.Error() + "\n"
		}
		errStr = ""
	} else if errFile == "/dev/null" {
		errStr = ""
	}
	return outStr, errStr, c.exit
}

func (sb *Sandbox) runScriptLocked(c *cmdCtx, script string, args []string) {
	savedPos := map[string]string{}
	for i := 0; i < 9; i++ {
		k := strconv.Itoa(i + 1)
		savedPos[k] = c.session.Env[k]
		if i < len(args) {
			c.session.Env[k] = args[i]
		} else {
			c.session.Env[k] = ""
		}
	}
	savedAll := c.session.Env["@"]
	savedN := c.session.Env["#"]
	c.session.Env["@"] = strings.Join(args, " ")
	c.session.Env["#"] = strconv.Itoa(len(args))

	o, e, code := sb.execLinesLocked(c.session, script)
	c.stdout.WriteString(o)
	c.stderr.WriteString(e)
	c.exit = code

	for k, v := range savedPos {
		c.session.Env[k] = v
	}
	c.session.Env["@"] = savedAll
	c.session.Env["#"] = savedN
}

func (sb *Sandbox) cmdBash(c *cmdCtx, args []string) {
	if len(args) == 0 {
		if c.stdin != "" {
			sb.runScriptLocked(c, c.stdin, nil)
		}
		return
	}
	if args[0] == "-c" && len(args) >= 2 {
		sb.runScriptLocked(c, args[1], args[2:])
		return
	}
	if args[0] == "-n" && len(args) >= 2 {
		// Basic syntax check
		vp := c.session.resolveVPath(args[1])
		if _, err := sb.readFileLocked(vp); err != nil {
			fmt.Fprintf(c.stderr, "bash: %s\n", err)
			c.exit = 1
		}
		return
	}
	vp := c.session.resolveVPath(args[0])
	content, err := sb.readFileLocked(vp)
	if err != nil {
		fmt.Fprintf(c.stderr, "bash: %s\n", err)
		c.exit = 127
		return
	}
	sb.runScriptLocked(c, content, args[1:])
}
