package server

import (
	"encoding/json"
	"net/http"
	"linux-forge/internal/linuxsim"
	"strings"
	"time"
)

func (s *Server) handleSystemDiffSummary(w http.ResponseWriter, r *http.Request) {
	var changed []linuxsim.ChangedFileSummary
	if engine, ok := s.activeContainer(); ok && s.container != nil {
		for _, p := range s.container.changedFiles(r.Context(), engine) {
			added, removed := 0, 0
			if diff, ok, _ := s.container.unifiedDiff(r.Context(), engine, p); ok {
				for _, line := range strings.Split(diff, "\n") {
					if strings.HasPrefix(line, "+") && !strings.HasPrefix(line, "+++") {
						added++
					} else if strings.HasPrefix(line, "-") && !strings.HasPrefix(line, "---") {
						removed++
					}
				}
			}
			changed = append(changed, linuxsim.ChangedFileSummary{Path: p, Added: added, Removed: removed})
		}
	} else {
		changed = s.sandbox.ChangedFiles()
	}
	writeJSON(w, http.StatusOK, map[string]any{"count": len(changed), "files": changed})
}

func (s *Server) handleSystemFileDiff(w http.ResponseWriter, r *http.Request) {
	p := strings.TrimSpace(r.URL.Query().Get("path"))
	if p == "" || !strings.HasPrefix(p, "/") || strings.Contains(p, "..") {
		writeErr(w, http.StatusBadRequest, "valid absolute path required")
		return
	}
	var diff string
	var changed bool
	var err error
	if engine, ok := s.activeContainer(); ok && s.container != nil {
		diff, changed, err = s.container.unifiedDiff(r.Context(), engine, p)
	} else {
		diff, changed, err = s.sandbox.UnifiedDiff(p)
	}
	if err != nil {
		writeErr(w, http.StatusNotFound, err.Error())
		return
	}
	writeJSON(w, http.StatusOK, map[string]any{"path": p, "changed": changed, "diff": diff})
}

func (s *Server) handleSystemFileSave(w http.ResponseWriter, r *http.Request) {
	var body struct {
		Path    string `json:"path"`
		Content string `json:"content"`
	}
	if err := json.NewDecoder(r.Body).Decode(&body); err != nil {
		writeErr(w, http.StatusBadRequest, "invalid JSON")
		return
	}
	p := strings.TrimSpace(body.Path)
	if p == "" || !strings.HasPrefix(p, "/") || strings.Contains(p, "..") {
		writeErr(w, http.StatusBadRequest, "valid absolute path required")
		return
	}
	var err error
	if engine, ok := s.activeContainer(); ok && s.container != nil {
		err = s.container.writeFile(r.Context(), engine, p, body.Content)
	} else {
		err = s.sandbox.WriteFile(p, body.Content)
	}
	if err != nil {
		writeErr(w, http.StatusInternalServerError, err.Error())
		return
	}
	lines := strings.Count(strings.TrimRight(body.Content, "\n"), "\n") + 1
	if strings.TrimSpace(body.Content) == "" {
		lines = 0
	}
	writeJSON(w, http.StatusOK, map[string]any{"ok": true, "path": p, "lines": lines})
}

func (s *Server) handleSRSDue(w http.ResponseWriter, _ *http.Request) {
	items := s.history.DueItems(time.Now())
	enriched := make([]map[string]any, 0, len(items))
	for _, it := range items {
		title := it.QuestionID
		bankTitle := it.BankID
		if b, ok := s.banks[it.BankID]; ok {
			bankTitle = b.Title
			if q, ok := b.FindQuestion(it.QuestionID); ok {
				title = q.Title
			}
		}
		enriched = append(enriched, map[string]any{
			"bankId":       it.BankID,
			"bankTitle":    bankTitle,
			"questionId":   it.QuestionID,
			"title":        title,
			"lastSeen":     it.LastSeen,
			"nextDue":      it.NextDue,
			"intervalDays": it.IntervalDays,
			"streak":       it.Streak,
			"due":          it.Due,
			"reason":       it.Reason,
		})
	}
	writeJSON(w, http.StatusOK, map[string]any{"items": enriched})
}

type roadmapTrack struct {
	ID       string   `json:"id"`
	Title    string   `json:"title"`
	Level    string   `json:"level"`
	Hours    int      `json:"hours"`
	Banks    []string `json:"banks"`
	Requires []string `json:"requires,omitempty"`
}

var defaultRoadmaps = []roadmapTrack{
	{ID: "core-linux", Title: "Linux Administrator Foundations", Level: "Beginner", Hours: 24, Banks: []string{"foundations-root", "infra-sysadmin", "linux-troubleshooting"}},
	{ID: "web-mw", Title: "Apache, Tomcat & Middleware Ops", Level: "Intermediate", Hours: 28, Banks: []string{"apache-httpd", "tomcat-java-apps", "app-servers-middleware", "web-troubleshooting", "middleware-ops"}, Requires: []string{"core-linux"}},
	{ID: "iac-auto", Title: "Ansible, Terraform & Automation", Level: "Intermediate", Hours: 22, Banks: []string{"ansible-automation", "terraform-iac", "scripting-automation"}, Requires: []string{"core-linux"}},
	{ID: "cloud-k8s", Title: "Containers, Kubernetes & Cloud", Level: "Intermediate–Adv", Hours: 32, Banks: []string{"containers-k8s-ops", "kubernetes-troubleshooting", "cloud-aws-gcp-azure", "service-mesh-api-gw"}, Requires: []string{"core-linux"}},
	{ID: "sec-iam", Title: "Security Hardening, IAM & DevSecOps", Level: "Advanced", Hours: 26, Banks: []string{"security-hardening", "security-compliance-devsecops", "iam-ldap-sso"}, Requires: []string{"core-linux"}},
	{ID: "net-storage", Title: "Networking, VPN/DNS, DB & Storage DR", Level: "Advanced", Hours: 28, Banks: []string{"networking-vpn-dns", "databases-messaging", "storage-backup-dr", "edge-cdn-mail-voip"}, Requires: []string{"core-linux"}},
	{ID: "sre-platform", Title: "SRE, CI/CD, Data & Platform Eng", Level: "Senior / Staff", Hours: 34, Banks: []string{"capstone-incidents", "devops-sre", "observability-cicd", "cicd-gitops-advanced", "sre-chaos-reliability", "data-engineering-streaming", "finops-platform-idp", "rhel-systemd-advanced"}, Requires: []string{"iac-auto", "cloud-k8s"}},
}

func (s *Server) handleRoadmaps(w http.ResponseWriter, _ *http.Request) {
	passed := map[string]bool{}
	bestPct := map[string]int{}
	for _, a := range s.history.List() {
		if a.Percent > bestPct[a.BankID] {
			bestPct[a.BankID] = a.Percent
		}
		if a.Passed {
			passed[a.BankID] = true
		}
	}
	out := make([]map[string]any, 0, len(defaultRoadmaps))
	for _, rm := range defaultRoadmaps {
		done := 0
		labs := 0
		tracks := make([]map[string]any, 0, len(rm.Banks))
		for _, bid := range rm.Banks {
			b, ok := s.banks[bid]
			if !ok {
				continue
			}
			labs += len(b.Questions)
			isDone := passed[bid]
			if isDone {
				done++
			}
			tracks = append(tracks, map[string]any{
				"id":      bid,
				"title":   b.Title,
				"labs":    len(b.Questions),
				"bestPct": bestPct[bid],
				"passed":  isDone,
			})
		}
		pct := 0
		if len(tracks) > 0 {
			pct = done * 100 / len(tracks)
		}
		out = append(out, map[string]any{
			"id":       rm.ID,
			"title":    rm.Title,
			"level":    rm.Level,
			"hours":    rm.Hours,
			"requires": rm.Requires,
			"total":    len(tracks),
			"done":     done,
			"pct":      pct,
			"labs":     labs,
			"tracks":   tracks,
		})
	}
	writeJSON(w, http.StatusOK, map[string]any{"roadmaps": out})
}

func (s *Server) handleTopology(w http.ResponseWriter, r *http.Request) {
	var unitActive func(name string) bool
	source := "sandbox"
	if engine, ok := s.activeContainer(); ok && s.container != nil {
		source = "container"
		unitActive = func(name string) bool {
			return s.container.unitActive(r.Context(), engine, name)
		}
	} else {
		st := s.sandbox.StateSnapshot()
		unitActive = func(name string) bool {
			if u, ok := st.Units[name]; ok {
				return u.Active == "active"
			}
			return false
		}
	}
	nodes := []map[string]any{
		{"id": "lb-01", "role": "Load Balancer", "tech": "Nginx / HAProxy", "port": 80, "healthy": unitActive("nginx.service")},
		{"id": "web-01", "role": "App / Web Server", "tech": "Apache / Tomcat", "port": 8080, "healthy": unitActive("apache2.service")},
		{"id": "db-01", "role": "Data Tier", "tech": "PostgreSQL / Redis", "port": 5432, "healthy": unitActive("postgresql.service")},
		{"id": "ctrl-01", "role": "Automation Control", "tech": "Ansible / Terraform", "port": 22, "healthy": unitActive("sshd.service")},
		{"id": "ctr-01", "role": "Container Engine", "tech": "Docker / k3s", "port": 2375, "healthy": unitActive("docker.service")},
	}
	edges := []map[string]any{
		{"from": "lb-01", "to": "web-01", "proto": "HTTP/8080", "ok": unitActive("nginx.service") && unitActive("apache2.service")},
		{"from": "web-01", "to": "db-01", "proto": "TCP/5432", "ok": unitActive("apache2.service") && unitActive("postgresql.service")},
		{"from": "ctrl-01", "to": "lb-01", "proto": "SSH/22", "ok": unitActive("sshd.service")},
		{"from": "ctrl-01", "to": "web-01", "proto": "SSH/22", "ok": unitActive("sshd.service")},
		{"from": "ctrl-01", "to": "ctr-01", "proto": "API/2375", "ok": unitActive("docker.service")},
	}
	writeJSON(w, http.StatusOK, map[string]any{"nodes": nodes, "edges": edges, "profile": s.cfg.Profile, "source": source})
}

var chaosScenarios = map[string]struct {
	title string
	cmd   string
	hint  string
	heal  string
}{
	"nginx-down": {
		title: "Nginx Reverse Proxy Outage",
		cmd:   "systemctl stop nginx",
		hint:  "Check `systemctl status nginx` and restore it with `systemctl start nginx`.",
		heal:  "systemctl start nginx",
	},
	"apache-down": {
		title: "Apache Web Tier Crash",
		cmd:   "systemctl stop apache2",
		hint:  "Inspect `systemctl status apache2` and recover the service.",
		heal:  "systemctl start apache2",
	},
	"db-down": {
		title: "PostgreSQL Service Stopped",
		cmd:   "systemctl stop postgresql",
		hint:  "Check `systemctl status postgresql` and bring the data tier back online.",
		heal:  "systemctl start postgresql",
	},
	"ufw-off": {
		title: "Firewall Disabled Drift",
		cmd:   "ufw disable",
		hint:  "Check `ufw status` and re-enable host firewall enforcement.",
		heal:  "ufw enable",
	},
	"sysctl-drift": {
		title: "Kernel Swappiness Regression",
		cmd:   "sysctl -w vm.swappiness=99",
		hint:  "Check `sysctl vm.swappiness` and tune it back to `10` or `60`.",
		heal:  "sysctl -w vm.swappiness=60",
	},
}

func (s *Server) handleChaosInject(w http.ResponseWriter, r *http.Request) {
	var body struct {
		Scenario string `json:"scenario"`
	}
	_ = json.NewDecoder(r.Body).Decode(&body)
	key := body.Scenario
	if key == "" {
		for k := range chaosScenarios {
			key = k
			break
		}
	}
	sc, ok := chaosScenarios[key]
	if !ok {
		writeErr(w, http.StatusBadRequest, "unknown chaos scenario")
		return
	}
	_, _, _ = s.sandbox.RunAsRoot(sc.cmd)
	writeJSON(w, http.StatusOK, map[string]any{"scenario": key, "title": sc.title, "hint": sc.hint})
}

func (s *Server) handleChaosHeal(w http.ResponseWriter, _ *http.Request) {
	for _, sc := range chaosScenarios {
		_, _, _ = s.sandbox.RunAsRoot(sc.heal)
	}
	writeJSON(w, http.StatusOK, map[string]any{"ok": true})
}
