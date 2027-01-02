package server

import (
	"bytes"
	"context"
	"fmt"
	"os/exec"
	"path"
	"slices"
	"strconv"
	"strings"
	"sync"
	"time"

	"linux-forge/internal/linuxsim"
)

const containerExecTimeout = 20 * time.Second

// containerCmdFn runs a command inside the lab container. Replaceable in tests.
type containerCmdFn func(ctx context.Context, engine, containerName, script string, stdin string) (stdout, stderr string, exitCode int, err error)

func defaultContainerCmd(ctx context.Context, engine, containerName, script, stdin string) (string, string, int, error) {
	if containerName == "" {
		containerName = defaultLabContainer
	}
	cmd := exec.CommandContext(ctx, engine, "exec", "-i", containerName, "/bin/bash", "-lc", script)
	if stdin != "" {
		cmd.Stdin = strings.NewReader(stdin)
	}
	var outBuf, errBuf bytes.Buffer
	cmd.Stdout = &outBuf
	cmd.Stderr = &errBuf
	err := cmd.Run()
	code := 0
	if err != nil {
		if ee, ok := err.(*exec.ExitError); ok {
			code = ee.ExitCode()
			err = nil
		}
	}
	return outBuf.String(), errBuf.String(), code, err
}

func isContainerProfile(profile string) bool {
	switch strings.ToLower(strings.TrimSpace(profile)) {
	case "docker", "lite", "apple", "full":
		return true
	default:
		return false
	}
}

func shellQuote(s string) string {
	return "'" + strings.ReplaceAll(s, "'", "'\"'\"'") + "'"
}

// containerBridge executes setup scripts, grader checks, and file operations
// against the running ubuntu:24.04 lab container when a container profile is active.
type containerBridge struct {
	mu       sync.Mutex
	runFn    containerCmdFn
	baseline map[string]string
}

func newContainerBridge() *containerBridge {
	return &containerBridge{
		runFn:    defaultContainerCmd,
		baseline: map[string]string{},
	}
}

func (cb *containerBridge) exec(ctx context.Context, engine, script, stdin string) (string, string, int, error) {
	if ctx == nil {
		var cancel context.CancelFunc
		ctx, cancel = context.WithTimeout(context.Background(), containerExecTimeout)
		defer cancel()
	} else if _, hasDeadline := ctx.Deadline(); !hasDeadline {
		var cancel context.CancelFunc
		ctx, cancel = context.WithTimeout(ctx, containerExecTimeout)
		defer cancel()
	}
	fn := cb.runFn
	if fn == nil {
		fn = defaultContainerCmd
	}
	return fn(ctx, engine, defaultLabContainer, script, stdin)
}

func (cb *containerBridge) readFile(ctx context.Context, engine, absPath string) (string, error) {
	if !strings.HasPrefix(absPath, "/") || strings.Contains(absPath, "..") {
		return "", fmt.Errorf("invalid path %q", absPath)
	}
	out, errOut, code, err := cb.exec(ctx, engine, "cat -- "+shellQuote(absPath), "")
	if err != nil {
		return "", err
	}
	if code != 0 {
		msg := strings.TrimSpace(errOut)
		if msg == "" {
			msg = fmt.Sprintf("file not found: %s", absPath)
		}
		return "", fmt.Errorf("%s", msg)
	}
	return out, nil
}

func (cb *containerBridge) writeFile(ctx context.Context, engine, absPath, content string) error {
	if !strings.HasPrefix(absPath, "/") || strings.Contains(absPath, "..") {
		return fmt.Errorf("invalid path %q", absPath)
	}
	dir := path.Dir(absPath)
	script := "mkdir -p -- " + shellQuote(dir) + " && cat > " + shellQuote(absPath)
	_, errOut, code, err := cb.exec(ctx, engine, script, content)
	if err != nil {
		return err
	}
	if code != 0 {
		return fmt.Errorf("write %s failed (exit %d): %s", absPath, code, strings.TrimSpace(errOut))
	}
	return nil
}

func (cb *containerBridge) snapshotBaseline(ctx context.Context, engine string, paths []string) {
	next := map[string]string{}
	for _, p := range paths {
		if !strings.HasPrefix(p, "/") || strings.Contains(p, "..") {
			continue
		}
		if content, err := cb.readFile(ctx, engine, p); err == nil {
			next[p] = content
		}
	}
	cb.mu.Lock()
	cb.baseline = next
	cb.mu.Unlock()
}

func (cb *containerBridge) changedFiles(ctx context.Context, engine string) []string {
	cb.mu.Lock()
	paths := make([]string, 0, len(cb.baseline))
	base := make(map[string]string, len(cb.baseline))
	for k, v := range cb.baseline {
		paths = append(paths, k)
		base[k] = v
	}
	cb.mu.Unlock()

	var changed []string
	for _, p := range paths {
		cur, err := cb.readFile(ctx, engine, p)
		if err != nil || cur != base[p] {
			changed = append(changed, p)
		}
	}
	slices.Sort(changed)
	return changed
}

func (cb *containerBridge) unifiedDiff(ctx context.Context, engine, absPath string) (string, bool, error) {
	cb.mu.Lock()
	before, had := cb.baseline[absPath]
	cb.mu.Unlock()
	after, err := cb.readFile(ctx, engine, absPath)
	if err != nil && !had {
		return "", false, err
	}
	if before == after {
		return "", false, nil
	}
	return simpleUnifiedDiff(absPath, before, after), true, nil
}

func simpleUnifiedDiff(absPath, before, after string) string {
	var sb strings.Builder
	fmt.Fprintf(&sb, "--- a%s\n+++ b%s\n", absPath, absPath)
	bl := strings.Split(before, "\n")
	al := strings.Split(after, "\n")
	maxLen := max(len(bl), len(al))
	for i := 0; i < maxLen; i++ {
		var b, a string
		hasB := i < len(bl)
		hasA := i < len(al)
		if hasB {
			b = bl[i]
		}
		if hasA {
			a = al[i]
		}
		if hasB && hasA && b == a {
			sb.WriteString(" " + b + "\n")
			continue
		}
		if hasB {
			sb.WriteString("-" + b + "\n")
		}
		if hasA {
			sb.WriteString("+" + a + "\n")
		}
	}
	return sb.String()
}

func (cb *containerBridge) listLabFiles(ctx context.Context, engine string) ([]linuxsim.LabFileInfo, error) {
	script := `for r in /opt /etc/apache2 /etc/nginx /etc/haproxy /etc/systemd/system /etc/ssh/sshd_config.d /etc/sysctl.d /etc/sudoers.d /etc/audit/rules.d /etc/bind /usr/local/bin; do
  [ -d "$r" ] && find "$r" -maxdepth 4 -type f 2>/dev/null
done | sort -u | head -n 400 | while IFS= read -r f; do
  sz=$(stat -c '%s' -- "$f" 2>/dev/null || echo 0)
  md=$(stat -c '%04a' -- "$f" 2>/dev/null || echo 0644)
  ln=$(wc -l < "$f" 2>/dev/null | tr -d ' ' || echo 0)
  printf '%s\t%s\t%s\t%s\n' "$f" "$sz" "$md" "$ln"
done`
	out, errOut, code, err := cb.exec(ctx, engine, script, "")
	if err != nil {
		return nil, err
	}
	if code != 0 && strings.TrimSpace(out) == "" {
		return nil, fmt.Errorf("listLabFiles failed (exit %d): %s", code, strings.TrimSpace(errOut))
	}
	var files []linuxsim.LabFileInfo
	for _, line := range strings.Split(out, "\n") {
		line = strings.TrimSpace(line)
		if line == "" {
			continue
		}
		parts := strings.Split(line, "\t")
		if len(parts) < 4 {
			continue
		}
		sz, _ := strconv.ParseInt(parts[1], 10, 64)
		ln, _ := strconv.Atoi(parts[3])
		files = append(files, linuxsim.LabFileInfo{
			Path:  parts[0],
			Size:  sz,
			Mode:  parts[2],
			Lines: ln,
		})
	}
	return files, nil
}

func (cb *containerBridge) unitActive(ctx context.Context, engine, unit string) bool {
	short := strings.TrimSuffix(unit, ".service")
	script := "if command -v systemctl >/dev/null 2>&1 && [ -d /run/systemd/system ]; then systemctl is-active " + shellQuote(unit) + " >/dev/null 2>&1; else service " + shellQuote(short) + " status >/dev/null 2>&1; fi"
	_, _, code, err := cb.exec(ctx, engine, script, "")
	return err == nil && code == 0
}

func (cb *containerBridge) overview(ctx context.Context, engine string) (map[string]any, error) {
	script := `printf 'HOST=%s\n' "$(hostname 2>/dev/null || echo srv-real-01)"
printf 'KERNEL=%s\n' "$(uname -r 2>/dev/null || echo unknown)"
printf 'UPTIME=%s\n' "$(uptime -p 2>/dev/null || echo up)"
printf 'PROCS=%s\n' "$(ps -e --no-headers 2>/dev/null | wc -l | tr -d ' ')"
printf 'PORTS=%s\n' "$(ss -tlnH 2>/dev/null | wc -l | tr -d ' ')"
ufw_st="inactive"
if command -v ufw >/dev/null 2>&1 && ufw status 2>/dev/null | grep -qi 'status: active'; then ufw_st="active"; fi
printf 'UFW=%s\n' "$ufw_st"`
	out, _, _, err := cb.exec(ctx, engine, script, "")
	if err != nil {
		return nil, err
	}
	kv := map[string]string{}
	for _, line := range strings.Split(out, "\n") {
		if k, v, ok := strings.Cut(strings.TrimSpace(line), "="); ok {
			kv[k] = v
		}
	}
	procCount, _ := strconv.Atoi(kv["PROCS"])
	portCount, _ := strconv.Atoi(kv["PORTS"])
	var units []map[string]any
	for _, u := range []string{"nginx.service", "apache2.service", "haproxy.service", "sshd.service", "cron.service", "postgresql.service", "docker.service"} {
		active := "inactive"
		if cb.unitActive(ctx, engine, u) {
			active = "active"
		}
		units = append(units, map[string]any{"name": u, "active": active})
	}
	return map[string]any{
		"hostname":        kv["HOST"],
		"kernel":          kv["KERNEL"],
		"uptime":          kv["UPTIME"],
		"processCount":    procCount,
		"listeningPorts":  portCount,
		"ufwStatus":       kv["UFW"],
		"units":           units,
		"runtime":         "container",
		"containerEngine": engine,
		"containerName":   defaultLabContainer,
	}, nil
}

func (s *Server) activeContainer() (string, bool) {
	if !isContainerProfile(s.cfg.Profile) {
		return "", false
	}
	return detectRunningLabContainer()
}
