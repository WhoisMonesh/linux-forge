package server

import (
	"bytes"
	"context"
	"fmt"
	"os/exec"
	"path"
	"slices"
	"strings"
	"sync"
	"time"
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

func (s *Server) activeContainer() (string, bool) {
	if !isContainerProfile(s.cfg.Profile) {
		return "", false
	}
	return detectRunningLabContainer()
}
