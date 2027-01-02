package updater

import (
	"encoding/json"
	"fmt"
	"net/http"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"sync"
	"time"
)

// Build-time metadata injected via -ldflags.
var (
	DefaultVersion = "0.7.1"
	DefaultCommit  = "dev"
	DefaultChannel = "main"
	DefaultBuiltAt = ""
)

type CommitEntry struct {
	SHA     string `json:"sha"`
	Message string `json:"message"`
	Date    string `json:"date"`
	Author  string `json:"author,omitempty"`
}

type Status struct {
	Version         string        `json:"version"`
	LatestVersion   string        `json:"latestVersion,omitempty"`
	UpdateReason    string        `json:"updateReason,omitempty"`
	CurrentCommit   string        `json:"currentCommit"`
	LatestCommit    string        `json:"latestCommit"`
	Channel         string        `json:"channel"`
	Profile         string        `json:"profile"`
	BuiltAt         string        `json:"builtAt,omitempty"`
	UpdateAvailable bool          `json:"updateAvailable"`
	CanSelfUpdate   bool          `json:"canSelfUpdate"`
	ManualCommand   string        `json:"manualCommand,omitempty"`
	Changelog       []CommitEntry `json:"changelog"`
	DismissedCommit string        `json:"dismissedCommit,omitempty"`
	CheckedAt       string        `json:"checkedAt"`
	LastError       string        `json:"lastError,omitempty"`
	Repo            string        `json:"repo"`
	ReleaseURL      string        `json:"releaseUrl,omitempty"`
}

type Config struct {
	Repo    string // e.g. WhoisMonesh/linux-forge
	Branch  string // main | dev
	Profile string // sandbox | docker | lite | apple | full
	WorkDir string
	BinPath string
}

type Manager struct {
	mu              sync.Mutex
	cfg             Config
	client          *http.Client
	dismissedCommit string
	apiBase         string
	cachedStatus    *Status
	cachedAt        time.Time
	cacheTTL        time.Duration
}

func New(cfg Config) *Manager {
	if cfg.Repo == "" {
		cfg.Repo = "WhoisMonesh/linux-forge"
	}
	if cfg.Branch == "" {
		if ch := envOr("LF_CHANNEL", DefaultChannel); ch != "" {
			cfg.Branch = ch
		} else {
			cfg.Branch = "main"
		}
	}
	if cfg.Profile == "" {
		cfg.Profile = "sandbox"
	}
	if cfg.WorkDir == "" {
		if wd, err := os.Getwd(); err == nil {
			cfg.WorkDir = wd
		}
	}
	return &Manager{
		cfg:      cfg,
		client:   &http.Client{Timeout: 8 * time.Second},
		apiBase:  "https://api.github.com",
		cacheTTL: 2 * time.Minute,
	}
}

func CurrentCommit() string {
	if c := os.Getenv("LF_COMMIT"); c != "" {
		return shortSHA(c)
	}
	return shortSHA(DefaultCommit)
}

func CurrentVersion() string {
	if v := os.Getenv("LF_VERSION"); v != "" {
		return v
	}
	return DefaultVersion
}

func shortSHA(s string) string {
	s = strings.TrimSpace(s)
	if len(s) > 7 {
		return s[:7]
	}
	return s
}

func envOr(k, fb string) string {
	if v := os.Getenv(k); v != "" {
		return v
	}
	return fb
}

func (m *Manager) isContainerProfile() bool {
	switch m.cfg.Profile {
	case "docker", "lite", "apple", "full":
		return true
	default:
		return false
	}
}

func (m *Manager) manualCommand() string {
	prof := m.cfg.Profile
	if prof == "docker" {
		prof = "lite"
	}
	return fmt.Sprintf("linux-forge update --profile %s --branch %s", prof, m.cfg.Branch)
}

func (m *Manager) Dismiss(sha string) {
	m.mu.Lock()
	defer m.mu.Unlock()
	m.dismissedCommit = shortSHA(sha)
}

func (m *Manager) Check() Status {
	cur := CurrentCommit()
	m.mu.Lock()
	if m.cachedStatus != nil && m.cacheTTL > 0 && time.Since(m.cachedAt) < m.cacheTTL && os.Getenv("LF_UPDATE_DISABLED") != "1" {
		cp := *m.cachedStatus
		cp.DismissedCommit = m.dismissedCommit
		cp.Changelog = append([]CommitEntry(nil), m.cachedStatus.Changelog...)
		m.mu.Unlock()
		return cp
	}
	dismissed := m.dismissedCommit
	m.mu.Unlock()

	st := Status{
		Version:         CurrentVersion(),
		LatestVersion:   CurrentVersion(),
		CurrentCommit:   cur,
		LatestCommit:    cur,
		Channel:         m.cfg.Branch,
		Profile:         m.cfg.Profile,
		BuiltAt:         DefaultBuiltAt,
		CanSelfUpdate:   !m.isContainerProfile(),
		Changelog:       []CommitEntry{},
		DismissedCommit: dismissed,
		CheckedAt:       time.Now().UTC().Format(time.RFC3339),
		Repo:            m.cfg.Repo,
		ReleaseURL:      fmt.Sprintf("https://github.com/%s/commits/%s", m.cfg.Repo, m.cfg.Branch),
	}
	if m.isContainerProfile() {
		st.ManualCommand = m.manualCommand()
	}
	if os.Getenv("LF_UPDATE_DISABLED") == "1" {
		return st
	}

	// Check latest GitHub Release tag (semver comparison) so outdated release binaries are always flagged.
	verNewer := false
	if relVer, relURL, err := m.fetchLatestRelease(); err == nil && relVer != "" {
		st.LatestVersion = relVer
		if isNewerSemver(relVer, st.Version) {
			verNewer = true
			st.UpdateAvailable = true
			st.UpdateReason = "release"
			if relURL != "" {
				st.ReleaseURL = relURL
			}
		}
	}

	isNightly := strings.EqualFold(m.cfg.Branch, "dev") || strings.EqualFold(m.cfg.Branch, "nightly")
	commits, err := m.fetchCommits(10)
	if err != nil {
		st.LastError = err.Error()
		// Preview OTA modal when LF_COMMIT=0000000 even if offline.
		if cur == "0000000" {
			st.LatestCommit = "preview"
			st.UpdateAvailable = true
			st.UpdateReason = "preview"
			st.Changelog = []CommitEntry{{
				SHA:     "preview",
				Message: "Preview OTA Update (--test-ota): simulated newer commit on " + m.cfg.Branch,
				Date:    st.CheckedAt,
			}}
		}
		m.mu.Lock()
		cp := st
		m.cachedStatus = &cp
		m.cachedAt = time.Now()
		m.mu.Unlock()
		return st
	}
	if len(commits) == 0 {
		return st
	}
	st.LatestCommit = commits[0].SHA
	shaChanged := cur != "" && cur != "dev" && !strings.HasPrefix(st.LatestCommit, cur) && !strings.HasPrefix(cur, st.LatestCommit)
	// Guard against GitHub API CDN lag returning an older ancestor commit right after a push/update.
	if shaChanged && !verNewer && cur != "0000000" && m.isRemoteOlderOrSame(cur, st.LatestCommit) {
		shaChanged = false
		st.LatestCommit = cur
	}
	// Stable (main) only alerts on newer semver releases — never spams CI/docs/chore commit popups.
	if cur == "0000000" {
		st.UpdateAvailable = true
		st.UpdateReason = "preview"
		st.Changelog = commits[:min(5, len(commits))]
	} else if verNewer {
		st.UpdateAvailable = true
		st.UpdateReason = "release"
		st.Changelog = commits[:min(5, len(commits))]
	} else if isNightly && shaChanged {
		st.UpdateAvailable = true
		st.UpdateReason = "commit"
		for _, c := range commits {
			if c.SHA == cur {
				break
			}
			st.Changelog = append(st.Changelog, c)
		}
		if len(st.Changelog) == 0 {
			st.Changelog = commits[:min(5, len(commits))]
		}
	} else if cur == "dev" {
		st.Changelog = commits[:min(5, len(commits))]
	}
	m.mu.Lock()
	cp := st
	cp.Changelog = append([]CommitEntry(nil), st.Changelog...)
	m.cachedStatus = &cp
	m.cachedAt = time.Now()
	m.mu.Unlock()
	return st
}

func (m *Manager) isRemoteOlderOrSame(cur, lat string) bool {
	url := fmt.Sprintf("%s/repos/%s/compare/%s...%s", m.apiBase, m.cfg.Repo, cur, lat)
	req, err := http.NewRequest(http.MethodGet, url, nil)
	if err != nil {
		return false
	}
	req.Header.Set("Accept", "application/vnd.github+json")
	req.Header.Set("User-Agent", "linux-forge-updater/"+CurrentVersion())
	resp, err := m.client.Do(req)
	if err != nil {
		return false
	}
	defer resp.Body.Close()
	if resp.StatusCode != http.StatusOK {
		return false
	}
	var raw struct {
		Status string `json:"status"`
	}
	if err := json.NewDecoder(resp.Body).Decode(&raw); err != nil {
		return false
	}
	return raw.Status == "behind" || raw.Status == "identical"
}

func (m *Manager) fetchLatestRelease() (string, string, error) {
	url := fmt.Sprintf("%s/repos/%s/releases/latest", m.apiBase, m.cfg.Repo)
	req, err := http.NewRequest(http.MethodGet, url, nil)
	if err != nil {
		return "", "", err
	}
	req.Header.Set("Accept", "application/vnd.github+json")
	req.Header.Set("User-Agent", "linux-forge-updater/"+CurrentVersion())
	resp, err := m.client.Do(req)
	if err != nil {
		return "", "", err
	}
	defer resp.Body.Close()
	if resp.StatusCode != http.StatusOK {
		return "", "", fmt.Errorf("github release API status %d", resp.StatusCode)
	}
	var raw struct {
		TagName string `json:"tag_name"`
		HTMLURL string `json:"html_url"`
	}
	if err := json.NewDecoder(resp.Body).Decode(&raw); err != nil {
		return "", "", err
	}
	return strings.TrimPrefix(strings.TrimSpace(raw.TagName), "v"), raw.HTMLURL, nil
}

func isNewerSemver(latest, current string) bool {
	parse := func(v string) [3]int {
		v = strings.TrimPrefix(strings.TrimSpace(v), "v")
		if idx := strings.IndexAny(v, "-+"); idx >= 0 {
			v = v[:idx]
		}
		parts := strings.Split(v, ".")
		var out [3]int
		for i := 0; i < 3 && i < len(parts); i++ {
			for _, ch := range parts[i] {
				if ch >= '0' && ch <= '9' {
					out[i] = out[i]*10 + int(ch-'0')
				} else {
					break
				}
			}
		}
		return out
	}
	a, b := parse(latest), parse(current)
	for i := 0; i < 3; i++ {
		if a[i] != b[i] {
			return a[i] > b[i]
		}
	}
	return false
}

func (m *Manager) fetchCommits(limit int) ([]CommitEntry, error) {
	url := fmt.Sprintf("%s/repos/%s/commits?sha=%s&per_page=%d", m.apiBase, m.cfg.Repo, m.cfg.Branch, limit)
	req, err := http.NewRequest(http.MethodGet, url, nil)
	if err != nil {
		return nil, err
	}
	req.Header.Set("Accept", "application/vnd.github+json")
	req.Header.Set("User-Agent", "linux-forge-updater/"+CurrentVersion())
	resp, err := m.client.Do(req)
	if err != nil {
		return nil, err
	}
	defer resp.Body.Close()
	if resp.StatusCode != http.StatusOK {
		return nil, fmt.Errorf("github API status %d", resp.StatusCode)
	}
	var raw []struct {
		SHA    string `json:"sha"`
		Commit struct {
			Message string `json:"message"`
			Author  struct {
				Name string `json:"name"`
				Date string `json:"date"`
			} `json:"author"`
		} `json:"commit"`
	}
	if err := json.NewDecoder(resp.Body).Decode(&raw); err != nil {
		return nil, err
	}
	out := make([]CommitEntry, 0, len(raw))
	for _, r := range raw {
		msg := strings.SplitN(strings.TrimSpace(r.Commit.Message), "\n", 2)[0]
		out = append(out, CommitEntry{
			SHA:     shortSHA(r.SHA),
			Message: msg,
			Date:    r.Commit.Author.Date,
			Author:  r.Commit.Author.Name,
		})
	}
	return out, nil
}

type ApplyResult struct {
	OK            bool   `json:"ok"`
	Restarting    bool   `json:"restarting"`
	Message       string `json:"message"`
	ManualCommand string `json:"manualCommand,omitempty"`
	BeforeCommit  string `json:"beforeCommit,omitempty"`
	AfterCommit   string `json:"afterCommit,omitempty"`
}

func (m *Manager) Apply() ApplyResult {
	if m.isContainerProfile() {
		cmd := m.manualCommand()
		return ApplyResult{
			OK:            false,
			Restarting:    false,
			ManualCommand: cmd,
			Message:       "Running in container mode. Run the host update command to rebuild cleanly.",
		}
	}
	wd := m.cfg.WorkDir
	if _, err := os.Stat(filepath.Join(wd, ".git")); err != nil {
		return ApplyResult{OK: false, Message: "Not a git checkout — cannot self-update in place."}
	}
	before := gitOutput(wd, "rev-parse", "--short", "HEAD")
	if out, err := exec.Command("git", "-C", wd, "pull", "--ff-only", "origin", m.cfg.Branch).CombinedOutput(); err != nil {
		return ApplyResult{OK: false, BeforeCommit: before, Message: fmt.Sprintf("git pull failed: %v (%s)", err, strings.TrimSpace(string(out)))}
	}
	after := gitOutput(wd, "rev-parse", "--short", "HEAD")
	diff := gitOutput(wd, "diff", "--name-only", before, after)
	if strings.Contains(diff, "web/") {
		cmd := exec.Command("npm", "run", "build")
		cmd.Dir = filepath.Join(wd, "web")
		if out, err := cmd.CombinedOutput(); err != nil {
			return ApplyResult{OK: false, BeforeCommit: before, AfterCommit: after, Message: fmt.Sprintf("UI rebuild failed: %v (%s)", err, strings.TrimSpace(string(out)))}
		}
	}
	bin := m.cfg.BinPath
	if bin == "" {
		bin = filepath.Join(wd, "bin", "lf-server")
	}
	ldflags := fmt.Sprintf("-X linux-forge/internal/updater.DefaultVersion=%s -X linux-forge/internal/updater.DefaultCommit=%s -X linux-forge/internal/updater.DefaultChannel=%s -X linux-forge/internal/updater.DefaultBuiltAt=%s",
		readVersionFile(wd), after, m.cfg.Branch, time.Now().UTC().Format(time.RFC3339))
	buildCmd := exec.Command("go", "build", "-ldflags", ldflags, "-o", bin, "./cmd/lf-server")
	buildCmd.Dir = wd
	if out, err := buildCmd.CombinedOutput(); err != nil {
		return ApplyResult{OK: false, BeforeCommit: before, AfterCommit: after, Message: fmt.Sprintf("go build failed: %v (%s)", err, strings.TrimSpace(string(out)))}
	}
	go func() {
		time.Sleep(600 * time.Millisecond)
		restartSelf(bin)
	}()
	return ApplyResult{
		OK:           true,
		Restarting:   true,
		BeforeCommit: before,
		AfterCommit:  after,
		Message:      fmt.Sprintf("Updated %s → %s. Restarting server...", before, after),
	}
}

func gitOutput(wd string, args ...string) string {
	full := append([]string{"-C", wd}, args...)
	b, err := exec.Command("git", full...).Output()
	if err != nil {
		return ""
	}
	return strings.TrimSpace(string(b))
}

func readVersionFile(wd string) string {
	b, err := os.ReadFile(filepath.Join(wd, "VERSION"))
	if err != nil {
		return DefaultVersion
	}
	if v := strings.TrimSpace(string(b)); v != "" {
		return v
	}
	return DefaultVersion
}
