package server

import (
	"context"
	"encoding/json"
	"io/fs"
	"net/http"
	"net/url"
	"os"
	"path/filepath"
	"runtime"
	"slices"
	"strconv"
	"strings"
	"sync"
	"time"

	"linux-forge/internal/bank"
	"linux-forge/internal/draw"
	"linux-forge/internal/grader"
	"linux-forge/internal/history"
	"linux-forge/internal/linuxsim"
	"linux-forge/internal/session"
	"linux-forge/internal/updater"
)

type Config struct {
	BanksDir     string
	StateDir     string
	StaticDir    string
	StaticFS     fs.FS
	GradeWorkers int
	Profile      string // sandbox | docker | lite | apple | full
	Channel      string // main | dev
}

type Server struct {
	mu              sync.RWMutex
	cfg             Config
	startedAt       time.Time
	banks           map[string]*bank.Bank
	order           []string
	sessions        *session.Manager
	history         *history.Store
	sandbox         *linuxsim.Sandbox
	container       *containerBridge
	updater         *updater.Manager
	lastResults     *grader.Results
	labMu           sync.Mutex
	activeSeededQID string
	savedQResults   map[string]grader.QuestionResult
	mux             *http.ServeMux
}

func New(cfg Config) (*Server, error) {
	if cfg.StateDir == "" {
		cfg.StateDir = ".data"
	}
	if cfg.GradeWorkers <= 0 {
		cfg.GradeWorkers = 4
	}
	if cfg.Profile == "" {
		cfg.Profile = "sandbox"
	}
	list, err := bank.LoadCatalog(cfg.BanksDir)
	if err != nil {
		return nil, err
	}
	sm, err := session.NewManager(filepath.Join(cfg.StateDir, "session.json"), time.Now)
	if err != nil {
		return nil, err
	}
	hs, err := history.Open(filepath.Join(cfg.StateDir, "history.json"))
	if err != nil {
		return nil, err
	}
	sb, err := linuxsim.OpenSandbox(filepath.Join(cfg.StateDir, "sandbox"), "srv-prod-01", "root")
	if err != nil {
		return nil, err
	}
	s := &Server{
		cfg:           cfg,
		startedAt:     time.Now(),
		banks:         map[string]*bank.Bank{},
		sessions:      sm,
		history:       hs,
		sandbox:       sb,
		container:     newContainerBridge(),
		savedQResults: map[string]grader.QuestionResult{},
		updater: updater.New(updater.Config{
			Repo:    "WhoisMonesh/linux-forge",
			Branch:  cfg.Channel,
			Profile: cfg.Profile,
		}),
		mux: http.NewServeMux(),
	}
	for _, b := range list {
		s.banks[b.ID] = b
		s.order = append(s.order, b.ID)
	}
	s.routes()
	return s, nil
}

func (s *Server) Handler() http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if isMutating(r.Method) && crossSite(r) {
			writeErr(w, http.StatusForbidden, "cross-origin request refused")
			return
		}
		s.mux.ServeHTTP(w, r)
	})
}

func isMutating(m string) bool {
	return m != http.MethodGet && m != http.MethodHead && m != http.MethodOptions
}

func crossSite(r *http.Request) bool {
	if sfs := r.Header.Get("Sec-Fetch-Site"); sfs != "" && sfs != "same-origin" && sfs != "none" {
		return true
	}
	if orig := r.Header.Get("Origin"); orig != "" {
		u, err := url.Parse(orig)
		if err != nil || !strings.EqualFold(u.Host, r.Host) {
			return true
		}
	}
	return false
}

func (s *Server) routes() {
	s.mux.HandleFunc("GET /healthz", func(w http.ResponseWriter, _ *http.Request) {
		w.Header().Set("Content-Type", "text/plain")
		_, _ = w.Write([]byte("ok"))
	})
	s.mux.HandleFunc("GET /api/info", s.handleInfo)
	s.mux.HandleFunc("GET /api/banks", s.handleBanks)
	s.mux.HandleFunc("GET /api/banks/{id}", s.handleBankDetail)
	s.mux.HandleFunc("GET /api/session", s.handleGetSession)
	s.mux.HandleFunc("POST /api/session/start", s.handleStart)
	s.mux.HandleFunc("POST /api/session/end", s.handleEnd)
	s.mux.HandleFunc("DELETE /api/session", s.handleReset)
	s.mux.HandleFunc("PUT /api/session/focus", s.handleFocus)
	s.mux.HandleFunc("GET /api/questions/{id}", s.handleQuestion)
	s.mux.HandleFunc("GET /api/questions/{id}/hints/{n}", s.handleHint)
	s.mux.HandleFunc("GET /api/questions/{id}/solution", s.handleSolution)
	s.mux.HandleFunc("PUT /api/questions/{id}/answer", s.handleAnswer)
	s.mux.HandleFunc("POST /api/questions/{id}/check", s.handleCheckOne)
	s.mux.HandleFunc("POST /api/questions/{id}/run-solution", s.handleRunSolution)
	s.mux.HandleFunc("POST /api/questions/check-all", s.handleCheckAll)
	s.mux.HandleFunc("POST /api/questions/{id}/reset", s.handleResetOne)
	s.mux.HandleFunc("GET /api/results", s.handleResults)
	s.mux.HandleFunc("GET /api/analytics", s.handleAnalytics)
	s.mux.HandleFunc("GET /api/history", s.handleHistory)
	s.mux.HandleFunc("GET /api/history/export", s.handleHistoryExport)
	s.mux.HandleFunc("POST /api/history/import", s.handleHistoryImport)
	s.mux.HandleFunc("DELETE /api/history", s.handleHistoryClear)
	s.mux.HandleFunc("GET /api/system/overview", s.handleSystemOverview)
	s.mux.HandleFunc("POST /api/system/reset", s.handleSystemReset)
	s.mux.HandleFunc("GET /api/system/files", s.handleSystemFiles)
	s.mux.HandleFunc("GET /api/system/file", s.handleSystemFile)
	s.mux.HandleFunc("GET /api/system/file/diff", s.handleSystemFileDiff)
	s.mux.HandleFunc("GET /api/system/diff-summary", s.handleSystemDiffSummary)
	s.mux.HandleFunc("PUT /api/system/file", s.handleSystemFileSave)
	s.mux.HandleFunc("GET /api/srs/due", s.handleSRSDue)
	s.mux.HandleFunc("GET /api/roadmaps", s.handleRoadmaps)
	s.mux.HandleFunc("GET /api/topology", s.handleTopology)
	s.mux.HandleFunc("POST /api/chaos/inject", s.handleChaosInject)
	s.mux.HandleFunc("POST /api/chaos/heal", s.handleChaosHeal)
	s.mux.HandleFunc("GET /api/system/audit", s.handleSystemAudit)
	s.mux.HandleFunc("DELETE /api/system/audit", s.handleSystemAuditClear)
	s.mux.HandleFunc("GET /api/search", s.handleSearch)
	s.mux.HandleFunc("GET /api/recommendations", s.handleRecommendations)
	s.mux.HandleFunc("GET /api/results/markdown", s.handleResultsMarkdown)
	s.mux.HandleFunc("GET /api/update/status", s.handleUpdateStatus)
	s.mux.HandleFunc("POST /api/update/apply", s.handleUpdateApply)
	s.mux.HandleFunc("POST /api/update/reload-banks", s.handleUpdateReloadBanks)
	s.mux.HandleFunc("POST /api/update/dismiss", s.handleUpdateDismiss)
	s.mux.HandleFunc("GET /api/issues/status", s.handleIssuesStatus)
	s.mux.HandleFunc("POST /api/issues/report", s.handleIssuesReport)
	s.mux.HandleFunc("GET /api/reference", s.handleReference)
	s.mux.HandleFunc("GET /api/guides", s.handleGuides)
	sandboxWS := linuxsim.WSHandler(func() (*linuxsim.Sandbox, string) {
		snap := s.sessions.Snapshot()
		user := "root"
		if b, ok := s.banks[snap.BankID]; ok && b.Environment.DefaultUser != "" {
			user = b.Environment.DefaultUser
		}
		return s.sandbox, user
	}, func() bool {
		return s.sessions.Snapshot().Status == session.StateRunning
	})
	s.mux.HandleFunc("GET /api/terminal", func(w http.ResponseWriter, r *http.Request) {
		if s.sessions.Snapshot().Status != session.StateRunning {
			http.Error(w, "terminal locked: start a lab session first", http.StatusForbidden)
			return
		}
		switch s.cfg.Profile {
		case "docker", "lite", "apple", "full":
			if engine, ok := detectRunningLabContainer(); ok {
				serveContainerWS(w, r, engine)
				return
			}
		}
		sandboxWS.ServeHTTP(w, r)
	})
	s.mountStatic()
}

func (s *Server) mountStatic() {
	var fsys fs.FS
	if s.cfg.StaticFS != nil {
		fsys = s.cfg.StaticFS
	} else if s.cfg.StaticDir != "" {
		if st, err := os.Stat(s.cfg.StaticDir); err == nil && st.IsDir() {
			fsys = os.DirFS(s.cfg.StaticDir)
		}
	}
	if fsys == nil {
		return
	}
	fileServer := http.FileServer(http.FS(fsys))
	s.mux.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		if strings.HasPrefix(r.URL.Path, "/api/") {
			writeErr(w, http.StatusNotFound, "not found")
			return
		}
		clean := strings.TrimPrefix(r.URL.Path, "/")
		if clean == "" {
			clean = "index.html"
		}
		if _, err := fs.Stat(fsys, clean); err != nil {
			r.URL.Path = "/"
		}
		fileServer.ServeHTTP(w, r)
	})
}

func (s *Server) handleInfo(w http.ResponseWriter, _ *http.Request) {
	totalQ := 0
	for _, b := range s.banks {
		totalQ += len(b.Questions)
	}
	cEngine, cActive := detectRunningLabContainer()
	writeJSON(w, http.StatusOK, map[string]any{
		"name":            "linux-forge",
		"version":         updater.CurrentVersion(),
		"commit":          updater.CurrentCommit(),
		"channel":         updater.DefaultChannel,
		"profile":         s.cfg.Profile,
		"runtimes":        detectRuntimes(),
		"containerActive": cActive,
		"containerEngine": cEngine,
		"sandboxReady":    s.sandbox != nil,
		"os":              runtime.GOOS + "/" + runtime.GOARCH,
		"totalTracks":     len(s.banks),
		"totalTasks":      totalQ,
		"uptimeSec":       int(time.Since(s.startedAt).Seconds()),
	})
}

func (s *Server) handleBanks(w http.ResponseWriter, _ *http.Request) {
	var out []map[string]any
	for _, id := range s.order {
		b := s.banks[id]
		out = append(out, map[string]any{
			"id":            b.ID,
			"title":         b.Title,
			"certification": b.Certification,
			"track":         b.Track,
			"level":         b.Level,
			"description":   b.Description,
			"examType":      b.ExamType,
			"duration":      b.DurationRaw,
			"durationSec":   int(b.Duration.Seconds()),
			"masterySec":    int(b.MasteryDur.Seconds()),
			"passingScore":  b.PassingScore,
			"examLength":    b.ExamLength,
			"questionCount": len(b.Questions),
			"domainWeights": b.DomainWeights,
			"environment":   b.Environment,
			"hasTips":       b.HasTips(),
		})
	}
	writeJSON(w, http.StatusOK, map[string]any{"banks": out})
}

func (s *Server) handleBankDetail(w http.ResponseWriter, r *http.Request) {
	b, ok := s.banks[r.PathValue("id")]
	if !ok {
		writeErr(w, http.StatusNotFound, "track not found")
		return
	}
	tips, _ := b.ReadTips()
	writeJSON(w, http.StatusOK, map[string]any{
		"id":            b.ID,
		"title":         b.Title,
		"certification": b.Certification,
		"description":   b.Description,
		"domainWeights": b.DomainWeights,
		"questionCount": len(b.Questions),
		"tips":          tips,
	})
}

func (s *Server) handleGetSession(w http.ResponseWriter, _ *http.Request) {
	snap := s.sessions.Snapshot()
	now := time.Now().UTC()
	out := map[string]any{
		"state":           snap.Status,
		"bankId":          snap.BankID,
		"bankTitle":       snap.BankTitle,
		"examType":        snap.ExamType,
		"mode":            snap.Mode,
		"seed":            snap.Seed,
		"retryOfSeed":     snap.RetryOfSeed,
		"startedAt":       snap.StartedAt,
		"endedAt":         snap.EndedAt,
		"durationSeconds": int(snap.Duration.Seconds()),
		"remainingSec":    int(snap.Remaining(now).Seconds()),
		"expired":         snap.Expired(now),
		"helpAllowed":     snap.HelpAllowed(),
		"answers":         snap.Answers,
	}
	if b, ok := s.banks[snap.BankID]; ok {
		var qs []map[string]any
		for _, qid := range snap.QuestionIDs {
			q, found := b.FindQuestion(qid)
			if !found {
				continue
			}
			hints, _ := b.ReadHints(qid, snap.Params[qid])
			qs = append(qs, map[string]any{
				"id":            q.ID,
				"title":         q.Title,
				"domain":        q.Domain,
				"difficulty":    q.Difficulty,
				"weight":        q.Weight,
				"targetSeconds": q.TargetSeconds,
				"hintCount":     len(hints),
			})
		}
		out["questions"] = qs
	}
	writeJSON(w, http.StatusOK, out)
}

func (s *Server) graderOptions(ctx context.Context, snap session.Session, workers int) grader.Options {
	opts := grader.Options{
		Workers:   workers,
		Sandbox:   s.sandbox,
		Params:    snap.Params,
		Answers:   snap.Answers,
		TimeSpent: snap.TimeSpent,
		Mode:      string(snap.Mode),
		Seed:      snap.Seed,
	}
	if engine, ok := s.activeContainer(); ok && s.container != nil {
		opts.ReadFileFn = func(absPath string) (string, error) {
			return s.container.readFile(ctx, engine, absPath)
		}
		opts.ExecFn = func(script string) (string, string, int) {
			out, errOut, code, err := s.container.exec(ctx, engine, script, "")
			if err != nil {
				return out, err.Error(), 1
			}
			return out, errOut, code
		}
	}
	return opts
}

func (s *Server) seedSingleLabLocked(b *bank.Bank, qid string, pm map[string]string) (string, int) {
	_ = s.sandbox.Reset(b.Environment.Hostname)
	stderr := ""
	code := 0
	script, has, err := b.ReadSetupScript(qid, pm)
	if err == nil && has {
		_, stderr, code = s.sandbox.RunAsRoot(script)
	}
	s.sandbox.SnapshotBaseline()
	if engine, ok := s.activeContainer(); ok && s.container != nil {
		ctx, cancel := context.WithTimeout(context.Background(), containerExecTimeout)
		if has && err == nil {
			_, cErr, cCode, execErr := s.container.exec(ctx, engine, script, "")
			if execErr != nil {
				stderr = execErr.Error()
				code = 1
			} else if cCode != 0 {
				stderr = cErr
				code = cCode
			}
		}
		labFiles := s.sandbox.ListLabFiles()
		paths := make([]string, 0, len(labFiles))
		for _, f := range labFiles {
			paths = append(paths, f.Path)
		}
		s.container.snapshotBaseline(ctx, engine, paths)
		cancel()
	}
	s.activeSeededQID = qid
	return stderr, code
}

func sameParamsMap(a, b map[string]map[string]string) bool {
	if len(a) != len(b) || len(a) == 0 {
		return false
	}
	for qid, pa := range a {
		pb, ok := b[qid]
		if !ok || len(pa) != len(pb) {
			return false
		}
		for k, v := range pa {
			if pb[k] != v {
				return false
			}
		}
	}
	return true
}

func (s *Server) mergeSavedResults(b *bank.Bank, res *grader.Results) *grader.Results {
	if res == nil || b == nil || b.ExamType != bank.TypeHandsOn {
		return res
	}
	s.labMu.Lock()
	active := s.activeSeededQID
	saved := make(map[string]grader.QuestionResult, len(s.savedQResults))
	for k, v := range s.savedQResults {
		saved[k] = v
	}
	s.labMu.Unlock()
	if len(saved) == 0 {
		return res
	}
	domMap := map[string]grader.DomainResult{}
	for _, d := range res.Domains {
		d.Earned = 0
		d.Total = 0
		d.QuestionCount = 0
		domMap[d.Domain] = d
	}
	earned, total := 0, 0
	for i := range res.Questions {
		qid := res.Questions[i].ID
		if qid != active {
			if prev, ok := saved[qid]; ok {
				res.Questions[i] = prev
			}
		}
		q := res.Questions[i]
		earned += q.Earned
		total += q.Total
		d := domMap[q.Domain]
		d.Domain = q.Domain
		d.Earned += q.Earned
		d.Total += q.Total
		d.QuestionCount++
		domMap[q.Domain] = d
	}
	var wSum, wScore float64
	for i := range res.Domains {
		d := domMap[res.Domains[i].Domain]
		res.Domains[i] = d
		if d.Total > 0 {
			wt := d.WeightPct
			if wt <= 0 {
				wt = 1
			}
			wSum += wt
			wScore += wt * (float64(d.Earned) / float64(d.Total))
		}
	}
	res.Earned = earned
	res.Total = total
	if total > 0 {
		res.PointsPercent = (earned * 100) / total
	}
	if wSum > 0 {
		res.Percent = int(wScore*100/wSum + 0.5)
	}
	res.Passed = res.Percent >= res.PassingScore
	return res
}

func (s *Server) handleStart(w http.ResponseWriter, r *http.Request) {
	var req struct {
		BankID      string   `json:"bankId"`
		Mode        string   `json:"mode"`
		Seed        string   `json:"seed"`
		RetryOfSeed string   `json:"retryOfSeed"`
		QuestionIDs []string `json:"questionIds"`
		Domains     []string `json:"domains"`
		Adaptive    bool     `json:"adaptive"`
		Length      int      `json:"length"`
	}
	if err := json.NewDecoder(r.Body).Decode(&req); err != nil {
		writeErr(w, http.StatusBadRequest, "invalid JSON")
		return
	}
	b, ok := s.banks[req.BankID]
	if !ok {
		writeErr(w, http.StatusNotFound, "track not found")
		return
	}
	if req.Mode == "" {
		req.Mode = string(session.ModeTraining)
	}
	var weak map[string]float64
	if req.Adaptive {
		weak = s.history.WeakDomains(b.ID)
	}
	var picked []bank.Question
	seed := req.Seed
	if len(req.QuestionIDs) > 0 {
		for _, qid := range req.QuestionIDs {
			if q, found := b.FindQuestion(qid); found {
				picked = append(picked, q)
			}
		}
		if len(picked) == 0 {
			writeErr(w, http.StatusBadRequest, "no valid questionIds found")
			return
		}
		var prevParams map[string]map[string]string
		if req.RetryOfSeed != "" {
			prevParams = map[string]map[string]string{}
			for _, q := range picked {
				prevParams[q.ID] = bank.ResolveParams(req.RetryOfSeed, q)
			}
		}
		for attempt := 0; attempt < 8; attempt++ {
			candSeed := req.Seed
			if attempt > 0 || candSeed == "" || (req.RetryOfSeed != "" && candSeed == req.RetryOfSeed) {
				_, candSeed = draw.Select(b, draw.Options{Length: 1})
			}
			candParams := map[string]map[string]string{}
			for _, q := range picked {
				candParams[q.ID] = bank.ResolveParams(candSeed, q)
			}
			if req.RetryOfSeed == "" || (candSeed != req.RetryOfSeed && !sameParamsMap(candParams, prevParams)) {
				seed = candSeed
				break
			}
			seed = candSeed
		}
	} else {
		picked, seed = draw.Select(b, draw.Options{
			Seed:            req.Seed,
			Domains:         req.Domains,
			Length:          req.Length,
			WeakDomains:     weak,
			AdaptiveEnabled: req.Adaptive,
		})
	}
	var qids []string
	params := map[string]map[string]string{}
	for _, q := range picked {
		qids = append(qids, q.ID)
		params[q.ID] = bank.ResolveParams(seed, q)
	}
	var dur time.Duration
	switch session.Mode(req.Mode) {
	case session.ModeTraining:
		dur = 0
	case session.ModeMastery:
		dur = b.MasteryDur
	case session.ModeExam:
		dur = b.Duration
	}
	// Start session BEFORE mutating the sandbox so ErrAlreadyRunning never wipes an active lab.
	snap, err := s.sessions.Start(session.StartParams{
		BankID:      b.ID,
		BankTitle:   b.Title,
		ExamType:    b.ExamType,
		Mode:        session.Mode(req.Mode),
		Seed:        seed,
		RetryOfSeed: req.RetryOfSeed,
		PoolDigest:  b.PoolDigest(),
		QuestionIDs: qids,
		Params:      params,
		Duration:    dur,
	})
	if err != nil {
		writeErr(w, http.StatusConflict, err.Error())
		return
	}
	// Strict single-lab isolation: reset sandbox and seed ONLY the first active lab.
	s.labMu.Lock()
	s.savedQResults = map[string]grader.QuestionResult{}
	s.activeSeededQID = ""
	if b.ExamType == bank.TypeHandsOn && len(qids) > 0 {
		s.seedSingleLabLocked(b, qids[0], params[qids[0]])
	}
	s.labMu.Unlock()
	s.mu.Lock()
	s.lastResults = nil
	s.mu.Unlock()
	writeJSON(w, http.StatusOK, map[string]any{"seed": snap.Seed, "questionCount": len(qids)})
}

func (s *Server) handleQuestion(w http.ResponseWriter, r *http.Request) {
	snap := s.sessions.Snapshot()
	if snap.Status != session.StateRunning {
		writeErr(w, http.StatusConflict, "no active session")
		return
	}
	qid := r.PathValue("id")
	if !slices.Contains(snap.QuestionIDs, qid) {
		writeErr(w, http.StatusNotFound, "question not in session")
		return
	}
	b := s.banks[snap.BankID]
	q, ok := b.FindQuestion(qid)
	if !ok {
		writeErr(w, http.StatusNotFound, "question not found")
		return
	}
	pm := snap.Params[qid]
	md, err := b.ReadQuestionMarkdown(qid, pm)
	if err != nil {
		writeErr(w, http.StatusInternalServerError, err.Error())
		return
	}
	out := map[string]any{
		"id":            q.ID,
		"title":         q.Title,
		"domain":        q.Domain,
		"difficulty":    q.Difficulty,
		"weight":        q.Weight,
		"targetSeconds": q.TargetSeconds,
		"params":        pm,
		"markdown":      md,
		"docs":          q.Docs,
		"tags":          q.Tags,
		"startUser":     q.StartUser,
	}
	if b.ExamType == bank.TypeMCQ {
		out["options"] = q.Options
		out["multi"] = q.Multi
	}
	writeJSON(w, http.StatusOK, out)
}

func (s *Server) handleHint(w http.ResponseWriter, r *http.Request) {
	snap := s.sessions.Snapshot()
	if !snap.HelpAllowed() {
		writeErr(w, http.StatusForbidden, session.ErrHelpLocked.Error())
		return
	}
	qid := r.PathValue("id")
	n, _ := strconv.Atoi(r.PathValue("n"))
	b := s.banks[snap.BankID]
	hints, err := b.ReadHints(qid, snap.Params[qid])
	if err != nil || len(hints) == 0 {
		writeJSON(w, http.StatusOK, map[string]any{"markdown": "No hint available for this task.", "total": 0})
		return
	}
	idx := max(0, min(n-1, len(hints)-1))
	writeJSON(w, http.StatusOK, map[string]any{"markdown": hints[idx], "tier": idx + 1, "total": len(hints)})
}

func (s *Server) handleSolution(w http.ResponseWriter, r *http.Request) {
	snap := s.sessions.Snapshot()
	if !snap.HelpAllowed() && snap.Status != session.StateEnded {
		writeErr(w, http.StatusForbidden, session.ErrHelpLocked.Error())
		return
	}
	qid := r.PathValue("id")
	b := s.banks[snap.BankID]
	sol, err := b.ReadSolution(qid, snap.Params[qid])
	if err != nil {
		writeErr(w, http.StatusNotFound, "solution not found")
		return
	}
	writeJSON(w, http.StatusOK, map[string]any{"markdown": sol})
}

func (s *Server) handleAnswer(w http.ResponseWriter, r *http.Request) {
	var req struct {
		Selected []int `json:"selected"`
	}
	if err := json.NewDecoder(r.Body).Decode(&req); err != nil {
		writeErr(w, http.StatusBadRequest, "invalid JSON")
		return
	}
	if err := s.sessions.Answer(r.PathValue("id"), req.Selected); err != nil {
		writeErr(w, http.StatusConflict, err.Error())
		return
	}
	writeJSON(w, http.StatusOK, map[string]any{"ok": true})
}

func (s *Server) handleFocus(w http.ResponseWriter, r *http.Request) {
	var req struct {
		QID string `json:"qid"`
	}
	if err := json.NewDecoder(r.Body).Decode(&req); err != nil {
		writeErr(w, http.StatusBadRequest, "invalid JSON")
		return
	}
	if err := s.sessions.Focus(req.QID); err != nil {
		writeErr(w, http.StatusConflict, err.Error())
		return
	}
	snap := s.sessions.Snapshot()
	if b, ok := s.banks[snap.BankID]; ok && b.ExamType == bank.TypeHandsOn && slices.Contains(snap.QuestionIDs, req.QID) {
		s.labMu.Lock()
		prev := s.activeSeededQID
		if prev != req.QID {
			if prev != "" && slices.Contains(snap.QuestionIDs, prev) {
				gctx, gcancel := context.WithTimeout(r.Context(), 15*time.Second)
				gres := grader.Grade(gctx, b, []string{prev}, s.graderOptions(gctx, snap, 1))
				gcancel()
				if len(gres.Questions) > 0 {
					s.savedQResults[prev] = gres.Questions[0]
				}
			}
			s.seedSingleLabLocked(b, req.QID, snap.Params[req.QID])
		}
		s.labMu.Unlock()
	}
	writeJSON(w, http.StatusOK, map[string]any{"ok": true, "activeQid": req.QID})
}

func (s *Server) handleCheckOne(w http.ResponseWriter, r *http.Request) {
	snap := s.sessions.Snapshot()
	if !snap.HelpAllowed() {
		writeErr(w, http.StatusForbidden, session.ErrHelpLocked.Error())
		return
	}
	qid := r.PathValue("id")
	b := s.banks[snap.BankID]
	ctx, cancel := context.WithTimeout(r.Context(), 30*time.Second)
	defer cancel()
	res := grader.Grade(ctx, b, []string{qid}, s.graderOptions(ctx, snap, 1))
	if len(res.Questions) == 0 {
		writeErr(w, http.StatusNotFound, "question not found")
		return
	}
	s.labMu.Lock()
	s.savedQResults[qid] = res.Questions[0]
	s.labMu.Unlock()
	writeJSON(w, http.StatusOK, res.Questions[0])
}

func (s *Server) handleCheckAll(w http.ResponseWriter, r *http.Request) {
	snap := s.sessions.Snapshot()
	if !snap.HelpAllowed() {
		writeErr(w, http.StatusForbidden, session.ErrHelpLocked.Error())
		return
	}
	b := s.banks[snap.BankID]
	ctx, cancel := context.WithTimeout(r.Context(), 90*time.Second)
	defer cancel()
	res := grader.Grade(ctx, b, snap.QuestionIDs, s.graderOptions(ctx, snap, s.cfg.GradeWorkers))
	res = s.mergeSavedResults(b, res)
	writeJSON(w, http.StatusOK, res)
}

func (s *Server) handleResetOne(w http.ResponseWriter, r *http.Request) {
	snap := s.sessions.Snapshot()
	if !snap.HelpAllowed() {
		writeErr(w, http.StatusForbidden, session.ErrHelpLocked.Error())
		return
	}
	qid := r.PathValue("id")
	b := s.banks[snap.BankID]
	if !slices.Contains(snap.QuestionIDs, qid) {
		writeErr(w, http.StatusNotFound, "question not in session")
		return
	}
	s.labMu.Lock()
	delete(s.savedQResults, qid)
	errOut, code := s.seedSingleLabLocked(b, qid, snap.Params[qid])
	s.labMu.Unlock()
	writeJSON(w, http.StatusOK, map[string]any{"ok": code == 0, "stderr": errOut})
}

func (s *Server) handleEnd(w http.ResponseWriter, r *http.Request) {
	snap, err := s.sessions.End()
	if err != nil {
		writeErr(w, http.StatusConflict, err.Error())
		return
	}
	b := s.banks[snap.BankID]
	elapsed := int(snap.EndedAt.Sub(snap.StartedAt).Seconds())
	ctx, cancel := context.WithTimeout(r.Context(), 90*time.Second)
	defer cancel()
	gopts := s.graderOptions(ctx, snap, s.cfg.GradeWorkers)
	gopts.DurationSec = int(snap.Duration.Seconds())
	gopts.ElapsedSec = elapsed
	res := grader.Grade(ctx, b, snap.QuestionIDs, gopts)
	res = s.mergeSavedResults(b, res)
	var domScores []history.DomainScore
	for _, d := range res.Domains {
		domScores = append(domScores, history.DomainScore{Domain: d.Domain, Earned: d.Earned, Total: d.Total})
	}
	var failedIDs []string
	for _, q := range res.Questions {
		if q.Verdict != "correct" {
			failedIDs = append(failedIDs, q.ID)
		}
	}
	if session.Recorded(snap.Mode) {
		_ = s.history.Record(history.Attempt{
			BankID: res.BankID, Certification: res.Certification, Mode: res.Mode, Seed: res.Seed,
			At: res.GradedAt, DurationSeconds: res.DurationSeconds, ElapsedSeconds: res.ElapsedSeconds,
			Percent: res.Percent, PointsPercent: res.PointsPercent, Earned: res.Earned, Total: res.Total,
			PassingScore: res.PassingScore, Passed: res.Passed, Domains: domScores, FailedIDs: failedIDs,
		})
	}
	s.mu.Lock()
	s.lastResults = res
	s.mu.Unlock()
	writeJSON(w, http.StatusOK, res)
}

func (s *Server) handleResults(w http.ResponseWriter, _ *http.Request) {
	s.mu.RLock()
	res := s.lastResults
	s.mu.RUnlock()
	if res == nil {
		writeErr(w, http.StatusNotFound, "no results available")
		return
	}
	writeJSON(w, http.StatusOK, res)
}

func (s *Server) handleReset(w http.ResponseWriter, _ *http.Request) {
	_ = s.sessions.Reset()
	s.labMu.Lock()
	s.activeSeededQID = ""
	s.savedQResults = map[string]grader.QuestionResult{}
	_ = s.sandbox.Reset("srv-prod-01")
	s.sandbox.SnapshotBaseline()
	s.labMu.Unlock()
	s.mu.Lock()
	s.lastResults = nil
	s.mu.Unlock()
	writeJSON(w, http.StatusOK, map[string]any{"ok": true})
}

func (s *Server) handleAnalytics(w http.ResponseWriter, _ *http.Request) {
	writeJSON(w, http.StatusOK, s.history.Analytics())
}

func (s *Server) handleHistory(w http.ResponseWriter, _ *http.Request) {
	writeJSON(w, http.StatusOK, map[string]any{"attempts": s.history.List()})
}

func (s *Server) handleHistoryExport(w http.ResponseWriter, _ *http.Request) {
	w.Header().Set("Content-Disposition", `attachment; filename="linux-forge-history.json"`)
	writeJSON(w, http.StatusOK, s.history.List())
}

func (s *Server) handleHistoryImport(w http.ResponseWriter, r *http.Request) {
	var incoming []history.Attempt
	if err := json.NewDecoder(r.Body).Decode(&incoming); err != nil {
		writeErr(w, http.StatusBadRequest, "expected JSON array of attempts")
		return
	}
	added, err := s.history.Import(incoming)
	if err != nil {
		writeErr(w, http.StatusInternalServerError, err.Error())
		return
	}
	writeJSON(w, http.StatusOK, map[string]any{"added": added})
}

func (s *Server) handleHistoryClear(w http.ResponseWriter, _ *http.Request) {
	_ = s.history.Clear()
	writeJSON(w, http.StatusOK, map[string]any{"ok": true})
}

func (s *Server) handleSystemOverview(w http.ResponseWriter, r *http.Request) {
	if engine, ok := s.activeContainer(); ok && s.container != nil {
		if ov, err := s.container.overview(r.Context(), engine); err == nil {
			writeJSON(w, http.StatusOK, ov)
			return
		}
	}
	writeJSON(w, http.StatusOK, s.sandbox.Overview())
}

func (s *Server) handleSystemReset(w http.ResponseWriter, _ *http.Request) {
	snap := s.sessions.Snapshot()
	host := "srv-prod-01"
	if b, ok := s.banks[snap.BankID]; ok && b.Environment.Hostname != "" {
		host = b.Environment.Hostname
	}
	s.labMu.Lock()
	if b, ok := s.banks[snap.BankID]; ok && b.ExamType == bank.TypeHandsOn && len(snap.QuestionIDs) > 0 {
		qid := s.activeSeededQID
		if qid == "" || !slices.Contains(snap.QuestionIDs, qid) {
			qid = snap.QuestionIDs[0]
		}
		delete(s.savedQResults, qid)
		s.seedSingleLabLocked(b, qid, snap.Params[qid])
	} else {
		_ = s.sandbox.Reset(host)
		s.sandbox.SnapshotBaseline()
	}
	s.labMu.Unlock()
	writeJSON(w, http.StatusOK, map[string]any{"ok": true})
}

func (s *Server) handleReference(w http.ResponseWriter, _ *http.Request) {
	refs := []map[string]string{
		{"category": "Users & Root", "cmd": "useradd -m -s /bin/bash -G sudo alice", "desc": "Create user with home dir, bash shell, and sudo group"},
		{"category": "Users & Root", "cmd": "usermod -aG docker alice", "desc": "Append user to supplementary group (always use -a!)"},
		{"category": "Users & Root", "cmd": "passwd -l bob && chage -M 90 alice", "desc": "Lock account / set 90-day password expiration"},
		{"category": "Users & Root", "cmd": "visudo -cf /etc/sudoers.d/deploy", "desc": "Validate drop-in sudoers policy safely"},
		{"category": "Permissions", "cmd": "chmod 2770 /srv/shared", "desc": "SGID bit so new files inherit group ownership"},
		{"category": "Permissions", "cmd": "chmod 1777 /tmp/drop", "desc": "Sticky bit so only owners can delete their files"},
		{"category": "Permissions", "cmd": "setfacl -m u:alice:rwx /opt/app", "desc": "Grant fine-grained POSIX ACL to a specific user"},
		{"category": "Permissions", "cmd": "chattr +i /etc/critical.conf", "desc": "Make file immutable even against root writes"},
		{"category": "Systemd", "cmd": "systemctl daemon-reload && systemctl enable --now app", "desc": "Reload unit files, enable at boot, and start now"},
		{"category": "Systemd", "cmd": "journalctl -u nginx.service -n 30", "desc": "Inspect recent logs for a systemd unit"},
		{"category": "Storage & LVM", "cmd": "pvcreate /dev/sdb && vgcreate vg_data /dev/sdb", "desc": "Initialize PV and create Volume Group"},
		{"category": "Storage & LVM", "cmd": "lvcreate -L 10G -n lv_app vg_data && mkfs.ext4 /dev/vg_data/lv_app", "desc": "Create Logical Volume and format ext4"},
		{"category": "Storage & LVM", "cmd": "lvextend -L +5G -r /dev/vg_data/lv_app", "desc": "Extend LV and resize filesystem online"},
		{"category": "Network & Firewall", "cmd": "ss -tulpn", "desc": "Show listening TCP/UDP sockets and owning PIDs"},
		{"category": "Network & Firewall", "cmd": "ufw default deny incoming && ufw allow 443/tcp && ufw enable", "desc": "Lock down incoming traffic and allow HTTPS"},
		{"category": "Network & Firewall", "cmd": "sysctl -w net.ipv4.ip_forward=1", "desc": "Enable IPv4 forwarding live in kernel"},
		{"category": "Troubleshooting", "cmd": "grep 'Failed password' /var/log/auth.log | awk '{print $11}' | sort | uniq -c | sort -rn", "desc": "Rank SSH brute-force source IPs"},
		{"category": "Troubleshooting", "cmd": "nginx -t && nginx -s reload", "desc": "Validate Nginx syntax and reload zero-downtime"},
		{"category": "Ansible", "cmd": "ansible all -i hosts.ini -m ping", "desc": "Verify SSH connectivity and Python across inventory"},
		{"category": "Ansible", "cmd": "ansible-playbook --syntax-check site.yml", "desc": "Validate Ansible playbook YAML before execution"},
		{"category": "Ansible", "cmd": "ansible-galaxy role init myrole", "desc": "Scaffold standard Ansible role layout"},
		{"category": "Ansible", "cmd": "ansible-vault encrypt secrets.yml", "desc": "Encrypt sensitive vars with AES256"},
		{"category": "Terraform", "cmd": "terraform init && terraform validate && terraform plan", "desc": "Initialize providers, validate HCL, preview changes"},
		{"category": "Terraform", "cmd": "terraform workspace new staging", "desc": "Isolate environment state into a named workspace"},
		{"category": "Containers & K8s", "cmd": "docker run -d --name app -p 8080:80 nginx:1.27-alpine", "desc": "Launch detached container with port mapping"},
		{"category": "Containers & K8s", "cmd": "kubectl apply -f manifest.yaml && kubectl get pods", "desc": "Apply Kubernetes manifest and verify Pods"},
		{"category": "Containers & K8s", "cmd": "helm create mychart", "desc": "Scaffold Helm v2 chart structure"},
		{"category": "Observability", "cmd": "promtool check config prometheus.yml", "desc": "Validate Prometheus alert and scrape configs"},
		{"category": "Web & Middleware", "cmd": "apachectl configtest && apachectl -M", "desc": "Validate Apache syntax and inspect loaded modules"},
		{"category": "Web & Middleware", "cmd": "catalina.sh configtest", "desc": "Check Tomcat server.xml syntax"},
		{"category": "Web & Middleware", "cmd": "haproxy -c -f /etc/haproxy/haproxy.cfg", "desc": "Validate HAProxy frontend/backend config"},
		{"category": "Web & Middleware", "cmd": "pm2 list && gunicorn --version", "desc": "Check Node.js PM2 / Python WSGI app servers"},
		{"category": "Databases", "cmd": "redis-cli ping && pg_ctl status", "desc": "Verify Redis cache and PostgreSQL service status"},
		{"category": "Networking", "cmd": "wg show && nft list ruleset", "desc": "Inspect WireGuard VPN tunnels and nftables rules"},
		{"category": "Cloud & GitOps", "cmd": "argocd app list && flux get all && trivy image nginx", "desc": "Inspect GitOps sync status and scan image CVEs"},
		{"category": "Storage & DR", "cmd": "zfs list && zpool status && exportfs -v", "desc": "Inspect ZFS datasets/pools and NFS exports"},
		{"category": "Storage & DR", "cmd": "find / -type f -perm -4000 2>/dev/null", "desc": "Audit all SUID binaries across the filesystem"},
		{"category": "Storage & DR", "cmd": "df -i && df -h", "desc": "Check both inode exhaustion and byte usage"},
		{"category": "Security", "cmd": "auditctl -l && ausearch -k identity", "desc": "List active auditd rules and query identity events"},
		{"category": "Security", "cmd": "fail2ban-client status sshd", "desc": "Check banned attacker IPs in SSHD jail"},
		{"category": "Security", "cmd": "getenforce && aa-status", "desc": "Inspect SELinux and AppArmor MAC status"},
		{"category": "Security", "cmd": "openssl x509 -in cert.crt -noout -dates", "desc": "Inspect TLS certificate expiry dates"},
		{"category": "Performance", "cmd": "vmstat 1 5 && iostat -xz 1", "desc": "Diagnose CPU, swap, and disk I/O bottlenecks"},
		{"category": "Performance", "cmd": "lsof -i :8080 && ss -s", "desc": "Find process owning a port and socket summary"},
		{"category": "Performance", "cmd": "journalctl -u nginx.service -p err -n 30", "desc": "Show recent error-level systemd logs"},
		{"category": "Automation", "cmd": "tar -czf /var/backups/etc.tar.gz /etc/nginx", "desc": "Create compressed backup tarball"},
		{"category": "Automation", "cmd": "sha256sum file && sha256sum -c sums.txt", "desc": "Generate and verify file integrity hashes"},
		{"category": "Automation", "cmd": "ln -sfn /srv/releases/v2 /srv/current", "desc": "Atomic blue/green symlink release cutover"},
		{"category": "Automation", "cmd": "crontab -l && ls -la /etc/cron.d/", "desc": "Inspect user and system cron schedules"},
	}
	writeJSON(w, http.StatusOK, map[string]any{"items": refs})
}

func writeJSON(w http.ResponseWriter, code int, v any) {
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(code)
	_ = json.NewEncoder(w).Encode(v)
}

func writeErr(w http.ResponseWriter, code int, msg string) {
	writeJSON(w, code, map[string]string{"error": msg})
}
