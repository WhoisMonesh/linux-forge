package server

import (
	"context"
	"strings"
	"testing"
)

func TestIsContainerProfile(t *testing.T) {
	for _, p := range []string{"docker", "lite", "apple", "full", "DOCKER", " Full "} {
		if !isContainerProfile(p) {
			t.Errorf("expected isContainerProfile(%q) == true", p)
		}
	}
	for _, p := range []string{"", "sandbox", "wasm", "local"} {
		if isContainerProfile(p) {
			t.Errorf("expected isContainerProfile(%q) == false", p)
		}
	}
}

func TestShellQuote(t *testing.T) {
	if got := shellQuote("/etc/app/it's.conf"); got != "'/etc/app/it'\"'\"'s.conf'" {
		t.Fatalf("unexpected shellQuote: %s", got)
	}
}

func TestContainerBridgeFileOpsAndDiff(t *testing.T) {
	fs := map[string]string{}
	cb := newContainerBridge()
	cb.runFn = func(_ context.Context, engine, name, script, stdin string) (string, string, int, error) {
		if engine != "docker" || name != defaultLabContainer {
			t.Fatalf("unexpected target: %s/%s", engine, name)
		}
		if strings.HasPrefix(script, "cat -- ") {
			p := strings.Trim(strings.TrimPrefix(script, "cat -- "), "'")
			v, ok := fs[p]
			if !ok {
				return "", "No such file", 1, nil
			}
			return v, "", 0, nil
		}
		if strings.Contains(script, "cat > ") {
			parts := strings.Split(script, "cat > ")
			p := strings.Trim(parts[1], "'")
			fs[p] = stdin
			return "", "", 0, nil
		}
		return "", "", 0, nil
	}

	ctx := context.Background()
	fs["/etc/demo.conf"] = "mode=broken\n"
	cb.snapshotBaseline(ctx, "docker", []string{"/etc/demo.conf"})

	if got := cb.changedFiles(ctx, "docker"); len(got) != 0 {
		t.Fatalf("expected 0 changed files, got %v", got)
	}

	if err := cb.writeFile(ctx, "docker", "/etc/demo.conf", "mode=fixed\n"); err != nil {
		t.Fatalf("writeFile failed: %v", err)
	}
	got, err := cb.readFile(ctx, "docker", "/etc/demo.conf")
	if err != nil || got != "mode=fixed\n" {
		t.Fatalf("readFile got %q, err=%v", got, err)
	}

	changed := cb.changedFiles(ctx, "docker")
	if len(changed) != 1 || changed[0] != "/etc/demo.conf" {
		t.Fatalf("expected [/etc/demo.conf], got %v", changed)
	}

	diff, isChanged, err := cb.unifiedDiff(ctx, "docker", "/etc/demo.conf")
	if err != nil || !isChanged {
		t.Fatalf("expected changed diff, err=%v isChanged=%v", err, isChanged)
	}
	if !strings.Contains(diff, "-mode=broken") || !strings.Contains(diff, "+mode=fixed") {
		t.Fatalf("unexpected diff:\n%s", diff)
	}

	if _, err := cb.readFile(ctx, "docker", "../etc/passwd"); err == nil {
		t.Fatal("expected traversal path error")
	}
	if err := cb.writeFile(ctx, "docker", "/etc/../passwd", "x"); err == nil {
		t.Fatal("expected traversal path error on write")
	}
}
