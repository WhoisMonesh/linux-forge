package server

import (
	"bytes"
	"context"
	"encoding/json"
	"net/http"
	"os/exec"
	"strings"
	"time"
)

const githubRepo = "WhoisMonesh/linux-forge"

var allowedIssueLabels = map[string]bool{
	"bug":         true,
	"lab":         true,
	"content":     true,
	"terminal":    true,
	"ui":          true,
	"enhancement": true,
}

func (s *Server) handleIssuesStatus(w http.ResponseWriter, r *http.Request) {
	ctx, cancel := context.WithTimeout(r.Context(), 5*time.Second)
	defer cancel()
	available := false
	if _, err := exec.LookPath("gh"); err == nil {
		if err := exec.CommandContext(ctx, "gh", "auth", "status").Run(); err == nil {
			available = true
		}
	}
	writeJSON(w, http.StatusOK, map[string]any{
		"ghAvailable": available,
		"repo":        githubRepo,
	})
}

func (s *Server) handleIssuesReport(w http.ResponseWriter, r *http.Request) {
	var req struct {
		Title  string   `json:"title"`
		Body   string   `json:"body"`
		Labels []string `json:"labels"`
	}
	if err := json.NewDecoder(http.MaxBytesReader(w, r.Body, 128*1024)).Decode(&req); err != nil {
		writeErr(w, http.StatusBadRequest, "invalid request body")
		return
	}
	title := strings.TrimSpace(req.Title)
	if title == "" || len(title) > 200 {
		writeErr(w, http.StatusBadRequest, "title must be 1-200 characters")
		return
	}
	body := strings.TrimSpace(req.Body)
	if len(body) > 60000 {
		body = body[:60000]
	}
	if _, err := exec.LookPath("gh"); err != nil {
		writeErr(w, http.StatusServiceUnavailable, "gh CLI not installed on local server")
		return
	}

	args := []string{"issue", "create", "--repo", githubRepo, "--title", title, "--body", body}
	for _, lbl := range req.Labels {
		l := strings.TrimSpace(strings.ToLower(lbl))
		if allowedIssueLabels[l] {
			args = append(args, "--label", l)
		}
	}

	ctx, cancel := context.WithTimeout(r.Context(), 20*time.Second)
	defer cancel()
	var stdout, stderr bytes.Buffer
	cmd := exec.CommandContext(ctx, "gh", args...)
	cmd.Stdout = &stdout
	cmd.Stderr = &stderr
	if err := cmd.Run(); err != nil {
		msg := strings.TrimSpace(stderr.String())
		if msg == "" {
			msg = err.Error()
		}
		writeErr(w, http.StatusBadGateway, msg)
		return
	}
	url := strings.TrimSpace(stdout.String())
	if idx := strings.LastIndex(url, "\n"); idx >= 0 {
		url = strings.TrimSpace(url[idx+1:])
	}
	writeJSON(w, http.StatusCreated, map[string]any{"url": url})
}
