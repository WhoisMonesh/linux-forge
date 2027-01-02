package server

import (
	"context"
	"fmt"
	"net/http"
	"os/exec"
	"regexp"
	"sort"
	"strconv"
	"strings"

	"linux-forge/internal/grader"
	"linux-forge/internal/session"
)

var solBashBlockRe = regexp.MustCompile("(?s)```bash\\s*\\n(.*?)```")

func (s *Server) handleRunSolution(w http.ResponseWriter, r *http.Request) {
	snap := s.sessions.Snapshot()
	if !snap.HelpAllowed() {
		writeErr(w, http.StatusForbidden, session.ErrHelpLocked.Error())
		return
	}
	qid := r.PathValue("id")
	b, ok := s.banks[snap.BankID]
	if !ok {
		writeErr(w, http.StatusNotFound, "bank not found")
		return
	}
	sol, err := b.ReadSolution(qid, snap.Params[qid])
	if err != nil {
		writeErr(w, http.StatusNotFound, err.Error())
		return
	}
	m := solBashBlockRe.FindStringSubmatch(sol)
	if m == nil {
		writeErr(w, http.StatusBadRequest, "no bash block in solution")
		return
	}
	cmd := strings.TrimSpace(m[1])
	var stdout, stderr string
	var exitCode int
	if engine, ok := s.activeContainer(); ok && s.container != nil {
		ctx, cancel := context.WithTimeout(r.Context(), containerExecTimeout)
		var execErr error
		stdout, stderr, exitCode, execErr = s.container.exec(ctx, engine, cmd, "")
		cancel()
		if execErr != nil {
			stderr = execErr.Error()
			exitCode = 1
		}
	} else {
		stdout, stderr, exitCode = s.sandbox.RunAsRoot(cmd)
	}
	res := grader.Grade(r.Context(), b, []string{qid}, s.graderOptions(r.Context(), snap, 1))
	var qr any
	if len(res.Questions) > 0 {
		qr = res.Questions[0]
	}
	writeJSON(w, http.StatusOK, map[string]any{
		"command":  cmd,
		"stdout":   stdout,
		"stderr":   stderr,
		"exitCode": exitCode,
		"result":   qr,
	})
}

func detectRuntimes() []string {
	var found []string
	for _, bin := range []string{"orbctl", "docker", "podman", "container"} {
		if _, err := exec.LookPath(bin); err == nil {
			name := bin
			if bin == "orbctl" {
				name = "orbstack"
			}
			found = append(found, name)
		}
	}
	return found
}

func (s *Server) handleSearch(w http.ResponseWriter, r *http.Request) {
	q := strings.ToLower(strings.TrimSpace(r.URL.Query().Get("q")))
	limit := 30
	if lStr := r.URL.Query().Get("limit"); lStr != "" {
		if n, err := strconv.Atoi(lStr); err == nil && n > 0 && n <= 100 {
			limit = n
		}
	}
	type hit struct {
		BankID     string `json:"bankId"`
		BankTitle  string `json:"bankTitle"`
		ExamType   string `json:"examType"`
		ID         string `json:"id"`
		Title      string `json:"title"`
		Domain     string `json:"domain"`
		Difficulty string `json:"difficulty,omitempty"`
	}
	var hits []hit
	for _, bid := range s.order {
		b := s.banks[bid]
		for _, item := range b.Questions {
			if q == "" ||
				strings.Contains(strings.ToLower(item.Title), q) ||
				strings.Contains(strings.ToLower(item.ID), q) ||
				strings.Contains(strings.ToLower(item.Domain), q) ||
				strings.Contains(strings.ToLower(b.ID), q) ||
				strings.Contains(strings.ToLower(b.Title), q) {
				hits = append(hits, hit{
					BankID: b.ID, BankTitle: b.Title, ExamType: b.ExamType,
					ID: item.ID, Title: item.Title, Domain: item.Domain, Difficulty: item.Difficulty,
				})
				if len(hits) >= limit {
					writeJSON(w, http.StatusOK, map[string]any{"query": q, "count": len(hits), "hits": hits})
					return
				}
			}
		}
	}
	writeJSON(w, http.StatusOK, map[string]any{"query": q, "count": len(hits), "hits": hits})
}

func (s *Server) handleRecommendations(w http.ResponseWriter, _ *http.Request) {
	attempts := s.history.List()
	type stat struct {
		sum, count int
	}
	byBank := map[string]*stat{}
	for _, a := range attempts {
		st, ok := byBank[a.BankID]
		if !ok {
			st = &stat{}
			byBank[a.BankID] = st
		}
		st.sum += a.Percent
		st.count++
	}
	type rec struct {
		BankID string `json:"bankId"`
		Title  string `json:"title"`
		Reason string `json:"reason"`
		AvgPct int    `json:"avgPct"`
	}
	var recs []rec
	for _, bid := range s.order {
		b := s.banks[bid]
		if st, ok := byBank[bid]; ok {
			avg := st.sum / st.count
			if avg < b.PassingScore {
				recs = append(recs, rec{BankID: bid, Title: b.Title, AvgPct: avg, Reason: fmt.Sprintf("Weak track (avg %d%% < %d%% pass)", avg, b.PassingScore)})
			}
		}
	}
	sort.Slice(recs, func(i, j int) bool { return recs[i].AvgPct < recs[j].AvgPct })
	if len(recs) < 4 {
		for _, bid := range []string{"foundations-root", "kubernetes-troubleshooting", "apache-httpd", "ansible-automation", "terraform-iac", "linux-troubleshooting"} {
			if len(recs) >= 4 {
				break
			}
			b, ok := s.banks[bid]
			if !ok {
				continue
			}
			if _, seen := byBank[bid]; !seen {
				recs = append(recs, rec{BankID: bid, Title: b.Title, AvgPct: 0, Reason: "Not practiced yet — recommended core track"})
			}
		}
	}
	if len(recs) > 6 {
		recs = recs[:6]
	}
	writeJSON(w, http.StatusOK, map[string]any{"recommendations": recs})
}

func (s *Server) handleSystemFiles(w http.ResponseWriter, r *http.Request) {
	if engine, ok := s.activeContainer(); ok && s.container != nil {
		if files, err := s.container.listLabFiles(r.Context(), engine); err == nil {
			writeJSON(w, http.StatusOK, map[string]any{"files": files, "source": "container"})
			return
		}
	}
	writeJSON(w, http.StatusOK, map[string]any{"files": s.sandbox.ListLabFiles(), "source": "sandbox"})
}

func (s *Server) handleSystemFile(w http.ResponseWriter, r *http.Request) {
	p := strings.TrimSpace(r.URL.Query().Get("path"))
	if p == "" || !strings.HasPrefix(p, "/") || strings.Contains(p, "..") {
		writeErr(w, http.StatusBadRequest, "valid absolute path required")
		return
	}
	var data string
	var err error
	if engine, ok := s.activeContainer(); ok && s.container != nil {
		data, err = s.container.readFile(r.Context(), engine, p)
	} else {
		data, err = s.sandbox.ReadFile(p)
	}
	if err != nil {
		writeErr(w, http.StatusNotFound, err.Error())
		return
	}
	lines := strings.Count(strings.TrimRight(data, "\n"), "\n") + 1
	if len(strings.TrimSpace(data)) == 0 {
		lines = 0
	}
	writeJSON(w, http.StatusOK, map[string]any{"path": p, "lines": lines, "content": data})
}

func (s *Server) handleSystemAudit(w http.ResponseWriter, _ *http.Request) {
	writeJSON(w, http.StatusOK, map[string]any{"entries": s.sandbox.AuditEntries()})
}

func (s *Server) handleSystemAuditClear(w http.ResponseWriter, _ *http.Request) {
	s.sandbox.ClearAudit()
	writeJSON(w, http.StatusOK, map[string]any{"ok": true})
}

func (s *Server) handleResultsMarkdown(w http.ResponseWriter, _ *http.Request) {
	s.mu.RLock()
	res := s.lastResults
	s.mu.RUnlock()
	if res == nil {
		writeErr(w, http.StatusNotFound, "no graded results yet")
		return
	}
	var sb strings.Builder
	status := "FAILED"
	if res.Passed {
		status = "PASSED"
	}
	fmt.Fprintf(&sb, "# linux-forge Exam Report — %s\n\n", res.Certification)
	fmt.Fprintf(&sb, "- **Track:** `%s`  |  **Mode:** `%s`  |  **Seed:** `%s`\n", res.BankID, res.Mode, res.Seed)
	fmt.Fprintf(&sb, "- **Score:** **%d%%** (%d/%d pts) — **%s** (passing: %d%%)\n", res.Percent, res.Earned, res.Total, status, res.PassingScore)
	fmt.Fprintf(&sb, "- **Graded At:** %s\n\n## Domain Breakdown\n\n", res.GradedAt.Format("2006-01-02 15:04:05 UTC"))
	sb.WriteString("| Domain | Earned | Total | Weight |\n|---|---:|---:|---:|\n")
	for _, d := range res.Domains {
		fmt.Fprintf(&sb, "| %s | %d | %d | %.0f%% |\n", d.Domain, d.Earned, d.Total, d.WeightPct)
	}
	sb.WriteString("\n## Task Results\n\n")
	for _, q := range res.Questions {
		fmt.Fprintf(&sb, "### %s — %s (%s: %d/%d pts)\n", q.ID, q.Title, strings.ToUpper(q.Verdict), q.Earned, q.Total)
		for _, c := range q.Checks {
			mark := "✗"
			if c.Passed {
				mark = "✓"
			}
			fmt.Fprintf(&sb, "- %s %s (%d/%d) — %s\n", mark, c.Desc, c.Earned, c.Points, c.Message)
		}
		sb.WriteString("\n")
	}
	w.Header().Set("Content-Type", "text/markdown; charset=utf-8")
	w.Header().Set("Content-Disposition", `attachment; filename="linux-forge-report.md"`)
	_, _ = w.Write([]byte(sb.String()))
}
