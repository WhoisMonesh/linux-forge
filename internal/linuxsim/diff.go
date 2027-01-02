package linuxsim

import (
	"fmt"
	"path"
	"strings"
)

// WriteFile writes content directly into the live sandbox virtual filesystem.
func (sb *Sandbox) WriteFile(vpath, content string) error {
	clean := path.Clean(vpath)
	if !strings.HasPrefix(clean, "/") {
		return fmt.Errorf("absolute path required: %s", vpath)
	}
	sb.mu.Lock()
	defer sb.mu.Unlock()
	uid, gid, mode := 0, 0, uint32(0o644)
	if m, ok := sb.state.Meta[clean]; ok && m != nil {
		uid, gid, mode = m.UID, m.GID, m.Mode
	}
	if err := sb.writeFileRawLocked(clean, content, uid, gid, mode); err != nil {
		return err
	}
	return sb.saveLocked()
}

// SnapshotBaseline records the initial content of all staged lab files so the UI
// can render live unified diffs against the starting incident state.
func (sb *Sandbox) SnapshotBaseline() {
	files := sb.ListLabFiles()
	snap := make(map[string]string, len(files))
	for _, fi := range files {
		if raw, err := sb.ReadFile(fi.Path); err == nil {
			snap[fi.Path] = raw
		}
	}
	sb.mu.Lock()
	sb.baseline = snap
	sb.mu.Unlock()
}

// RefreshBaselineAfterReset captures newly reset file contents if they were not
// already present in the baseline map (or overwrites when force=true).
func (sb *Sandbox) RefreshBaselineAfterReset(before map[string]string) {
	files := sb.ListLabFiles()
	sb.mu.Lock()
	if sb.baseline == nil {
		sb.baseline = map[string]string{}
	}
	sb.mu.Unlock()
	for _, fi := range files {
		raw, err := sb.ReadFile(fi.Path)
		if err != nil {
			continue
		}
		if prev, existed := before[fi.Path]; !existed || prev != raw {
			sb.mu.Lock()
			sb.baseline[fi.Path] = raw
			sb.mu.Unlock()
		}
	}
}

// SnapshotCurrentMap returns current contents of all lab files for diff comparison.
func (sb *Sandbox) SnapshotCurrentMap() map[string]string {
	files := sb.ListLabFiles()
	out := make(map[string]string, len(files))
	for _, fi := range files {
		if raw, err := sb.ReadFile(fi.Path); err == nil {
			out[fi.Path] = raw
		}
	}
	return out
}

// ChangedFileSummary describes a lab file modified relative to its baseline.
type ChangedFileSummary struct {
	Path    string `json:"path"`
	Added   int    `json:"added"`
	Removed int    `json:"removed"`
}

// ChangedFiles lists all staged lab files modified or newly created relative to baseline.
func (sb *Sandbox) ChangedFiles() []ChangedFileSummary {
	sb.mu.Lock()
	base := make(map[string]string, len(sb.baseline))
	for k, v := range sb.baseline {
		base[k] = v
	}
	sb.mu.Unlock()
	out := []ChangedFileSummary{}
	seen := map[string]bool{}
	for p, orig := range base {
		seen[p] = true
		cur, err := sb.ReadFile(p)
		if err != nil || cur == orig {
			continue
		}
		oLines := splitLines(orig)
		nLines := splitLines(cur)
		maxN := len(oLines)
		if len(nLines) > maxN {
			maxN = len(nLines)
		}
		added, removed := 0, 0
		for i := 0; i < maxN; i++ {
			hasO := i < len(oLines)
			hasN := i < len(nLines)
			if hasO && hasN && oLines[i] == nLines[i] {
				continue
			}
			if hasO {
				removed++
			}
			if hasN {
				added++
			}
		}
		out = append(out, ChangedFileSummary{Path: p, Added: added, Removed: removed})
	}
	// Include newly created files not present in initial baseline.
	for _, fi := range sb.ListLabFiles() {
		if seen[fi.Path] {
			continue
		}
		raw, err := sb.ReadFile(fi.Path)
		if err != nil {
			continue
		}
		out = append(out, ChangedFileSummary{Path: fi.Path, Added: len(splitLines(raw)), Removed: 0})
	}
	return out
}

// UnifiedDiff returns a compact unified diff between the initial baseline snapshot
// and the current content of vpath.
func (sb *Sandbox) UnifiedDiff(vpath string) (string, bool, error) {
	clean := path.Clean(vpath)
	current, err := sb.ReadFile(clean)
	if err != nil {
		return "", false, err
	}
	sb.mu.Lock()
	orig, hasBase := "", false
	if sb.baseline != nil {
		orig, hasBase = sb.baseline[clean]
	}
	sb.mu.Unlock()
	if !hasBase {
		orig = current
	}
	if orig == current {
		return fmt.Sprintf("--- a%s\n+++ b%s\n(no changes from initial staged state)\n", clean, clean), false, nil
	}
	oldLines := splitLines(orig)
	newLines := splitLines(current)
	var b strings.Builder
	fmt.Fprintf(&b, "--- a%s\n+++ b%s\n@@ -1,%d +1,%d @@\n", clean, clean, len(oldLines), len(newLines))
	maxN := len(oldLines)
	if len(newLines) > maxN {
		maxN = len(newLines)
	}
	for i := 0; i < maxN; i++ {
		var o, n string
		hasO := i < len(oldLines)
		hasN := i < len(newLines)
		if hasO {
			o = oldLines[i]
		}
		if hasN {
			n = newLines[i]
		}
		switch {
		case hasO && hasN && o == n:
			fmt.Fprintf(&b, " %s\n", o)
		default:
			if hasO {
				fmt.Fprintf(&b, "-%s\n", o)
			}
			if hasN {
				fmt.Fprintf(&b, "+%s\n", n)
			}
		}
	}
	return b.String(), true, nil
}

func splitLines(s string) []string {
	t := strings.TrimRight(strings.ReplaceAll(s, "\r\n", "\n"), "\n")
	if t == "" {
		return nil
	}
	return strings.Split(t, "\n")
}
