package grader

import (
	"encoding/json"
	"fmt"
	"regexp"
	"strconv"
	"strings"

	"linux-forge/internal/bank"
	"linux-forge/internal/linuxsim"
)

// runBehavioralCheck handles format-aware & runtime behavioral check kinds:
// regex_match, json_key, yaml_key, ini_value, systemd_directive,
// command_exit, tcp_listen, http_status.
func runBehavioralCheck(c bank.CheckSpec, sb *linuxsim.Sandbox, pass func(string, string) CheckResult, fail func(string, string, string) CheckResult) (CheckResult, bool) {
	return runBehavioralCheckIO(c, sb, sb.ReadFile, sb.RunAsRoot, pass, fail)
}

func runBehavioralCheckIO(
	c bank.CheckSpec,
	sb *linuxsim.Sandbox,
	readFile func(string) (string, error),
	execCmd func(string) (string, string, int),
	pass func(string, string) CheckResult,
	fail func(string, string, string) CheckResult,
) (CheckResult, bool) {
	switch c.Kind {
	case "regex_match":
		raw, err := readFile(c.Path)
		if err != nil {
			if c.Absent {
				return pass("file absent", "absent"), true
			}
			return fail(fmt.Sprintf("%s missing", c.Path), "missing", c.Regex), true
		}
		if c.MinLines > 0 && countLines(raw) < c.MinLines {
			return fail(fmt.Sprintf("%s has %d lines, need >= %d", c.Path, countLines(raw), c.MinLines), strconv.Itoa(countLines(raw)), fmt.Sprintf(">= %d", c.MinLines)), true
		}
		re, err := regexp.Compile(c.Regex)
		if err != nil {
			return fail(fmt.Sprintf("invalid regex %q: %v", c.Regex, err), "", c.Regex), true
		}
		matched := re.MatchString(raw)
		if c.Absent {
			if !matched {
				return pass("pattern absent", "absent"), true
			}
			return fail(fmt.Sprintf("%s still matches /%s/", c.Path, c.Regex), "matched", "absent"), true
		}
		if matched {
			return pass("pattern matched", re.FindString(raw)), true
		}
		return fail(fmt.Sprintf("%s did not match /%s/", c.Path, c.Regex), "no match", c.Regex), true

	case "json_key":
		raw, err := readFile(c.Path)
		if err != nil {
			return fail(fmt.Sprintf("%s missing", c.Path), "missing", c.Key), true
		}
		var doc any
		if err := json.Unmarshal([]byte(raw), &doc); err != nil {
			return fail(fmt.Sprintf("%s invalid JSON: %v", c.Path, err), "invalid json", "valid json"), true
		}
		val, found := lookupJSONPath(doc, c.Key)
		if c.Absent {
			if !found {
				return pass(fmt.Sprintf("key %s absent", c.Key), "absent"), true
			}
			return fail(fmt.Sprintf("key %s still present (%v)", c.Key, val), fmt.Sprint(val), "absent"), true
		}
		if !found {
			return fail(fmt.Sprintf("JSON key %q not found in %s", c.Key, c.Path), "missing", c.Key), true
		}
		got := formatScalar(val)
		if c.Equals != "" && got != c.Equals {
			return fail(fmt.Sprintf("%s=%q, want %q", c.Key, got, c.Equals), got, c.Equals), true
		}
		if c.Contains != "" && !strings.Contains(got, c.Contains) {
			return fail(fmt.Sprintf("%s=%q missing %q", c.Key, got, c.Contains), got, c.Contains), true
		}
		return pass(fmt.Sprintf("%s=%s", c.Key, got), got), true

	case "ini_value", "systemd_directive":
		raw, err := readFile(c.Path)
		if err != nil {
			return fail(fmt.Sprintf("%s missing", c.Path), "missing", c.Key), true
		}
		val, found := lookupINI(raw, c.Section, c.Key)
		if c.Absent {
			if !found {
				return pass(fmt.Sprintf("%s absent", c.Key), "absent"), true
			}
			return fail(fmt.Sprintf("%s=%q still present", c.Key, val), val, "absent"), true
		}
		if !found {
			label := c.Key
			if c.Section != "" {
				label = "[" + c.Section + "] " + c.Key
			}
			return fail(fmt.Sprintf("%s not found in %s", label, c.Path), "missing", firstNonEmpty(c.Equals, c.Contains, c.Key)), true
		}
		if c.Equals != "" && val != c.Equals {
			return fail(fmt.Sprintf("%s=%q, want %q", c.Key, val, c.Equals), val, c.Equals), true
		}
		if c.Contains != "" && !strings.Contains(val, c.Contains) {
			return fail(fmt.Sprintf("%s=%q missing %q", c.Key, val, c.Contains), val, c.Contains), true
		}
		return pass(fmt.Sprintf("%s=%s", c.Key, val), val), true

	case "yaml_key":
		raw, err := readFile(c.Path)
		if err != nil {
			return fail(fmt.Sprintf("%s missing", c.Path), "missing", c.Key), true
		}
		val, found := lookupYAMLPath(raw, c.Key)
		if c.Absent {
			if !found {
				return pass(fmt.Sprintf("yaml key %s absent", c.Key), "absent"), true
			}
			return fail(fmt.Sprintf("yaml key %s still present (%s)", c.Key, val), val, "absent"), true
		}
		if !found {
			return fail(fmt.Sprintf("YAML key %q not found in %s", c.Key, c.Path), "missing", firstNonEmpty(c.Equals, c.Contains, c.Key)), true
		}
		if c.Equals != "" && val != c.Equals {
			return fail(fmt.Sprintf("%s=%q, want %q", c.Key, val, c.Equals), val, c.Equals), true
		}
		if c.Contains != "" && !strings.Contains(val, c.Contains) {
			return fail(fmt.Sprintf("%s=%q missing %q", c.Key, val, c.Contains), val, c.Contains), true
		}
		return pass(fmt.Sprintf("%s=%s", c.Key, val), val), true

	case "command_exit":
		out, errb, code := execCmd(c.Command)
		wantCode := 0
		if c.Expect != "" {
			if n, err := strconv.Atoi(strings.TrimSpace(c.Expect)); err == nil {
				wantCode = n
			}
		}
		if code != wantCode {
			msg := strings.TrimSpace(firstNonEmpty(errb, out))
			return fail(fmt.Sprintf("exit=%d (want %d): %s", code, wantCode, msg), strconv.Itoa(code), strconv.Itoa(wantCode)), true
		}
		combined := strings.TrimSpace(out + "\n" + errb)
		if c.Contains != "" && !strings.Contains(combined, c.Contains) {
			return fail(fmt.Sprintf("exit=%d ok, output missing %q", code, c.Contains), combined, c.Contains), true
		}
		if c.Equals != "" && strings.TrimSpace(out) != c.Equals {
			return fail(fmt.Sprintf("output=%q, want %q", strings.TrimSpace(out), c.Equals), strings.TrimSpace(out), c.Equals), true
		}
		return pass(fmt.Sprintf("command exited %d", code), strconv.Itoa(code)), true

	case "tcp_listen":
		if c.Port <= 0 {
			return fail("tcp_listen check missing port", "", ""), true
		}
		st := sb.StateSnapshot()
		listening := false
		source := ""
		for _, p := range st.Processes {
			if p.Port == c.Port {
				listening = true
				source = p.Command
				break
			}
		}
		if !listening {
			portStr := fmt.Sprintf(":%d->", c.Port)
			for _, ct := range st.Containers {
				if ct.Running && strings.Contains(ct.Ports, portStr) {
					listening = true
					source = "container:" + ct.Name
					break
				}
			}
		}
		if c.Absent {
			if !listening {
				return pass(fmt.Sprintf("port %d not listening", c.Port), "closed"), true
			}
			return fail(fmt.Sprintf("port %d still listening (%s)", c.Port, source), "open", "closed"), true
		}
		if listening {
			return pass(fmt.Sprintf("port %d listening (%s)", c.Port, source), strconv.Itoa(c.Port)), true
		}
		return fail(fmt.Sprintf("port %d is not listening", c.Port), "closed", strconv.Itoa(c.Port)), true

	case "http_status":
		want := c.Status
		if want <= 0 {
			want = 200
		}
		cmd := "curl -s -o /dev/null -w '%{http_code}' " + c.URL
		out, _, code := execCmd(cmd)
		gotCode, _ := strconv.Atoi(strings.TrimSpace(out))
		if code == 0 && gotCode == want {
			return pass(fmt.Sprintf("HTTP %d from %s", gotCode, c.URL), strconv.Itoa(gotCode)), true
		}
		return fail(fmt.Sprintf("HTTP %q (exit %d), want %d", strings.TrimSpace(out), code, want), strings.TrimSpace(out), strconv.Itoa(want)), true
	}
	return CheckResult{}, false
}

func lookupJSONPath(doc any, dotPath string) (any, bool) {
	cur := doc
	for _, seg := range strings.Split(dotPath, ".") {
		if seg == "" {
			continue
		}
		switch node := cur.(type) {
		case map[string]any:
			v, ok := node[seg]
			if !ok {
				return nil, false
			}
			cur = v
		case []any:
			idx, err := strconv.Atoi(seg)
			if err != nil || idx < 0 || idx >= len(node) {
				return nil, false
			}
			cur = node[idx]
		default:
			return nil, false
		}
	}
	return cur, true
}

func formatScalar(v any) string {
	switch t := v.(type) {
	case string:
		return t
	case float64:
		if t == float64(int64(t)) {
			return strconv.FormatInt(int64(t), 10)
		}
		return strconv.FormatFloat(t, 'f', -1, 64)
	case bool:
		return strconv.FormatBool(t)
	case nil:
		return "null"
	default:
		b, _ := json.Marshal(t)
		return string(b)
	}
}

func lookupINI(raw, wantSection, wantKey string) (string, bool) {
	curSection := ""
	keyLower := strings.ToLower(strings.TrimSpace(wantKey))
	secLower := strings.ToLower(strings.TrimSpace(wantSection))
	for _, ln := range strings.Split(strings.ReplaceAll(raw, "\r\n", "\n"), "\n") {
		t := strings.TrimSpace(ln)
		if t == "" || strings.HasPrefix(t, "#") || strings.HasPrefix(t, ";") {
			continue
		}
		if strings.HasPrefix(t, "[") && strings.HasSuffix(t, "]") {
			curSection = strings.ToLower(strings.TrimSpace(t[1 : len(t)-1]))
			continue
		}
		eq := strings.IndexByte(t, '=')
		if eq <= 0 {
			continue
		}
		k := strings.ToLower(strings.TrimSpace(t[:eq]))
		v := strings.TrimSpace(t[eq+1:])
		v = strings.Trim(v, `"'`)
		if k == keyLower && (secLower == "" || curSection == secLower) {
			return v, true
		}
	}
	return "", false
}

type yamlFrame struct {
	indent int
	key    string
}

// lookupYAMLPath performs a pure-Go indentation-aware dot-path lookup
// (e.g. "server.port" or "tasks.0.name" or "spec.replicas").
func lookupYAMLPath(raw, dotPath string) (string, bool) {
	parts := strings.Split(dotPath, ".")
	var stack []yamlFrame
	listIdx := map[int]int{}
	for _, rawLine := range strings.Split(strings.ReplaceAll(raw, "\r\n", "\n"), "\n") {
		trimmed := strings.TrimSpace(rawLine)
		if trimmed == "" || strings.HasPrefix(trimmed, "#") || trimmed == "---" || trimmed == "..." {
			continue
		}
		indent := len(rawLine) - len(strings.TrimLeft(rawLine, " "))
		for len(stack) > 0 && stack[len(stack)-1].indent >= indent {
			popped := stack[len(stack)-1]
			delete(listIdx, popped.indent)
			stack = stack[:len(stack)-1]
		}
		if strings.HasPrefix(trimmed, "- ") {
			idx := listIdx[indent]
			listIdx[indent] = idx + 1
			stack = append(stack, yamlFrame{indent: indent, key: strconv.Itoa(idx)})
			rest := strings.TrimSpace(trimmed[2:])
			if col := strings.IndexByte(rest, ':'); col > 0 {
				k := strings.TrimSpace(rest[:col])
				v := strings.Trim(strings.TrimSpace(rest[col+1:]), `"'`)
				pathKeys := make([]string, 0, len(stack)+1)
				for _, f := range stack {
					pathKeys = append(pathKeys, f.key)
				}
				pathKeys = append(pathKeys, k)
				if equalSlice(pathKeys, parts) {
					return v, true
				}
				if v == "" {
					stack = append(stack, yamlFrame{indent: indent + 2, key: k})
				}
			} else if equalSlice(stackKeys(stack), parts) {
				return strings.Trim(rest, `"'`), true
			}
			continue
		}
		col := strings.IndexByte(trimmed, ':')
		if col <= 0 {
			continue
		}
		k := strings.TrimSpace(trimmed[:col])
		v := strings.TrimSpace(trimmed[col+1:])
		if idx := strings.Index(v, " #"); idx >= 0 {
			v = strings.TrimSpace(v[:idx])
		}
		v = strings.Trim(v, `"'`)
		stack = append(stack, yamlFrame{indent: indent, key: k})
		if equalSlice(stackKeys(stack), parts) {
			return v, true
		}
		if v != "" {
			stack = stack[:len(stack)-1]
		}
	}
	return "", false
}

func stackKeys(stack []yamlFrame) []string {
	out := make([]string, len(stack))
	for i, f := range stack {
		out[i] = f.key
	}
	return out
}

func equalSlice(a, b []string) bool {
	if len(a) != len(b) {
		return false
	}
	for i := range a {
		if a[i] != b[i] {
			return false
		}
	}
	return true
}
