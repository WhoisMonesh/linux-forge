package grader

import (
	"context"
	"fmt"
	"math/big"
	"path"
	"regexp"
	"slices"
	"strconv"
	"strings"
	"sync"
	"time"

	"linux-forge/internal/bank"
	"linux-forge/internal/linuxsim"
)

type CheckResult struct {
	ID      string `json:"id"`
	Desc    string `json:"desc"`
	Kind    string `json:"kind"`
	Points  int    `json:"points"`
	Earned  int    `json:"earned"`
	Passed  bool   `json:"passed"`
	Message string `json:"message"`
	Actual  string `json:"actual,omitempty"`
	Expect  string `json:"expect,omitempty"`
	Why     string `json:"why,omitempty"`
}

type QuestionResult struct {
	ID               string        `json:"id"`
	Title            string        `json:"title"`
	Domain           string        `json:"domain"`
	Difficulty       string        `json:"difficulty,omitempty"`
	Earned           int           `json:"earned"`
	Total            int           `json:"total"`
	Verdict          string        `json:"verdict"` // correct | partial | failed
	TimeSpentSeconds int           `json:"timeSpentSeconds,omitempty"`
	TargetSeconds    int           `json:"targetSeconds,omitempty"`
	Checks           []CheckResult `json:"checks,omitempty"`
	Selected         []int         `json:"selected,omitempty"`
	Correct          []int         `json:"correct,omitempty"`
	Options          []string      `json:"options,omitempty"`
	Multi            bool          `json:"multi,omitempty"`
	Solution         string        `json:"solution,omitempty"`
}

type DomainResult struct {
	Domain        string  `json:"domain"`
	Earned        int     `json:"earned"`
	Total         int     `json:"total"`
	WeightPct     float64 `json:"weightPct"`
	QuestionCount int     `json:"questionCount"`
}

type Results struct {
	BankID          string           `json:"bankId"`
	Certification   string           `json:"certification"`
	Mode            string           `json:"mode"`
	Seed            string           `json:"seed"`
	GradedAt        time.Time        `json:"gradedAt"`
	DurationSeconds int              `json:"durationSeconds"`
	ElapsedSeconds  int              `json:"elapsedSeconds"`
	Earned          int              `json:"earned"`
	Total           int              `json:"total"`
	Percent         int              `json:"percent"`
	PointsPercent   int              `json:"pointsPercent"`
	PassingScore    int              `json:"passingScore"`
	Passed          bool             `json:"passed"`
	DurationMs      int64            `json:"durationMs"`
	Questions       []QuestionResult `json:"questions"`
	Domains         []DomainResult   `json:"domains"`
}

type Options struct {
	Workers     int
	Sandbox     *linuxsim.Sandbox
	ReadFileFn  func(absPath string) (string, error)
	ExecFn      func(script string) (stdout, stderr string, exitCode int)
	Params      map[string]map[string]string
	Answers     map[string][]int
	TimeSpent   map[string]int
	Mode        string
	Seed        string
	DurationSec int
	ElapsedSec  int
}

func (o Options) readFile(path string) (string, error) {
	if o.ReadFileFn != nil {
		return o.ReadFileFn(path)
	}
	return o.Sandbox.ReadFile(path)
}

func (o Options) execCmd(script string) (string, string, int) {
	if o.ExecFn != nil {
		return o.ExecFn(script)
	}
	return o.Sandbox.RunAsRoot(script)
}

func Grade(_ context.Context, b *bank.Bank, qids []string, opts Options) *Results {
	start := time.Now()
	if opts.Workers <= 0 {
		opts.Workers = 4
	}
	res := &Results{
		BankID:          b.ID,
		Certification:   b.Certification,
		Mode:            opts.Mode,
		Seed:            opts.Seed,
		GradedAt:        start.UTC(),
		DurationSeconds: opts.DurationSec,
		ElapsedSeconds:  opts.ElapsedSec,
		PassingScore:    b.PassingScore,
		Questions:       make([]QuestionResult, len(qids)),
	}

	if b.ExamType == bank.TypeMCQ {
		for i, qid := range qids {
			q, ok := b.FindQuestion(qid)
			if !ok {
				continue
			}
			pm := opts.Params[qid]
			sel := slices.Clone(opts.Answers[qid])
			slices.Sort(sel)
			cor := slices.Clone(q.Correct)
			slices.Sort(cor)
			pts := q.Weight
			if pts <= 0 {
				pts = 1
			}
			earned, verdict := 0, "failed"
			if slices.Equal(sel, cor) {
				earned = pts
				verdict = "correct"
			}
			sol, _ := b.ReadSolution(qid, pm)
			res.Questions[i] = QuestionResult{
				ID: q.ID, Title: q.Title, Domain: q.Domain, Difficulty: q.Difficulty,
				Earned: earned, Total: pts, Verdict: verdict,
				TimeSpentSeconds: opts.TimeSpent[q.ID], TargetSeconds: q.TargetSeconds,
				Selected: sel, Correct: cor, Options: q.Options, Multi: q.Multi, Solution: sol,
			}
		}
		finalize(res, b)
		res.DurationMs = time.Since(start).Milliseconds()
		return res
	}

	type job struct {
		idx int
		qid string
	}
	ch := make(chan job, len(qids))
	for i, qid := range qids {
		ch <- job{idx: i, qid: qid}
	}
	close(ch)
	workers := min(opts.Workers, max(len(qids), 1))
	var wg sync.WaitGroup
	for w := 0; w < workers; w++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			for j := range ch {
				q, ok := b.FindQuestion(j.qid)
				if !ok {
					continue
				}
				res.Questions[j.idx] = gradeQuestion(b, q, opts.Params[j.qid], opts)
			}
		}()
	}
	wg.Wait()
	finalize(res, b)
	res.DurationMs = time.Since(start).Milliseconds()
	return res
}

func gradeQuestion(b *bank.Bank, q bank.Question, params map[string]string, opts Options) QuestionResult {
	sol, _ := b.ReadSolution(q.ID, params)
	qr := QuestionResult{
		ID: q.ID, Title: q.Title, Domain: q.Domain, Difficulty: q.Difficulty,
		TimeSpentSeconds: opts.TimeSpent[q.ID], TargetSeconds: q.TargetSeconds, Solution: sol,
	}
	checks, err := b.ReadChecks(q.ID, params)
	if err != nil {
		qr.Checks = []CheckResult{{ID: "load", Desc: "load checks.json", Kind: "error", Points: max(q.Weight, 1), Message: err.Error()}}
		qr.Total = max(q.Weight, 1)
		qr.Verdict = "failed"
		return qr
	}
	for _, c := range checks {
		var cr CheckResult
		if opts.ReadFileFn != nil || opts.ExecFn != nil {
			cr = runCheckWithIO(b, q.ID, c, opts.Sandbox, opts.readFile, opts.execCmd, opts.ExecFn != nil)
		} else {
			cr = RunCheck(b, q.ID, c, opts.Sandbox)
		}
		qr.Checks = append(qr.Checks, cr)
		qr.Total += cr.Points
		qr.Earned += cr.Earned
	}
	switch {
	case qr.Total > 0 && qr.Earned >= qr.Total:
		qr.Verdict = "correct"
	case qr.Earned > 0:
		qr.Verdict = "partial"
	default:
		qr.Verdict = "failed"
	}
	return qr
}

func RunCheck(b *bank.Bank, qid string, c bank.CheckSpec, sb *linuxsim.Sandbox) CheckResult {
	if sb == nil {
		return CheckResult{ID: c.ID, Desc: c.Desc, Kind: c.Kind, Points: c.Points, Why: c.Why, Message: "sandbox not initialized"}
	}
	return runCheckWithIO(b, qid, c, sb, sb.ReadFile, sb.RunAsRoot, false)
}

func runCheckWithIO(
	b *bank.Bank,
	qid string,
	c bank.CheckSpec,
	sb *linuxsim.Sandbox,
	readFile func(string) (string, error),
	execCmd func(string) (string, string, int),
	realMode bool,
) CheckResult {
	cr := CheckResult{ID: c.ID, Desc: c.Desc, Kind: c.Kind, Points: c.Points, Why: c.Why}
	if sb == nil && !realMode {
		cr.Message = "sandbox not initialized"
		return cr
	}
	pass := func(msg, actual string) CheckResult {
		cr.Passed = true
		cr.Earned = c.Points
		cr.Message = msg
		cr.Actual = actual
		return cr
	}
	fail := func(msg, actual, expect string) CheckResult {
		cr.Message = msg
		cr.Actual = actual
		cr.Expect = expect
		return cr
	}

	if realMode {
		if res, handled := runRealCheck(c, readFile, execCmd, pass, fail); handled {
			return res
		}
	}

	switch c.Kind {
	case "user_exists":
		u, _, ok := sb.GetUser(c.User)
		if c.Absent {
			if !ok {
				return pass("user removed/absent", "absent")
			}
			return fail(fmt.Sprintf("user %q still exists", c.User), "present", "absent")
		}
		if !ok {
			return fail(fmt.Sprintf("user %q not found", c.User), "missing", c.User)
		}
		if c.UID > 0 && u.UID != c.UID {
			return fail(fmt.Sprintf("uid=%d, want %d", u.UID, c.UID), strconv.Itoa(u.UID), strconv.Itoa(c.UID))
		}
		return pass(fmt.Sprintf("user %s exists (uid=%d)", u.Name, u.UID), fmt.Sprintf("uid=%d", u.UID))

	case "user_group":
		_, groups, ok := sb.GetUser(c.User)
		if !ok {
			return fail(fmt.Sprintf("user %q not found", c.User), "missing", c.Group)
		}
		in := slices.Contains(groups, c.Group)
		if c.Absent {
			if !in {
				return pass("user not in group", strings.Join(groups, ","))
			}
			return fail(fmt.Sprintf("user %s is still in group %s", c.User, c.Group), strings.Join(groups, ","), "not "+c.Group)
		}
		if in {
			return pass(fmt.Sprintf("%s is member of %s", c.User, c.Group), strings.Join(groups, ","))
		}
		return fail(fmt.Sprintf("%s not in group %s", c.User, c.Group), strings.Join(groups, ","), c.Group)

	case "user_shell":
		u, _, ok := sb.GetUser(c.User)
		if !ok {
			return fail(fmt.Sprintf("user %q not found", c.User), "missing", c.Shell)
		}
		if u.Shell == c.Shell {
			return pass("shell matched", u.Shell)
		}
		return fail(fmt.Sprintf("shell=%s, want %s", u.Shell, c.Shell), u.Shell, c.Shell)

	case "user_locked":
		u, _, ok := sb.GetUser(c.User)
		if !ok {
			return fail(fmt.Sprintf("user %q not found", c.User), "missing", "locked")
		}
		isLocked := u.Locked || strings.HasPrefix(u.Password, "!")
		want := !c.Absent
		if isLocked == want {
			return pass(fmt.Sprintf("locked=%v", isLocked), fmt.Sprintf("%v", isLocked))
		}
		return fail(fmt.Sprintf("locked=%v, want %v", isLocked, want), fmt.Sprintf("%v", isLocked), fmt.Sprintf("%v", want))

	case "user_maxdays":
		u, _, ok := sb.GetUser(c.User)
		if !ok {
			return fail("user not found", "missing", c.Equals)
		}
		want, _ := strconv.Atoi(c.Equals)
		if u.MaxDays == want {
			return pass(fmt.Sprintf("maxDays=%d", u.MaxDays), strconv.Itoa(u.MaxDays))
		}
		return fail(fmt.Sprintf("maxDays=%d, want %d", u.MaxDays, want), strconv.Itoa(u.MaxDays), c.Equals)

	case "group_exists":
		g, ok := sb.GetGroup(c.Group)
		if c.Absent {
			if !ok {
				return pass("group absent", "absent")
			}
			return fail(fmt.Sprintf("group %q still exists", c.Group), "present", "absent")
		}
		if !ok {
			return fail(fmt.Sprintf("group %q not found", c.Group), "missing", c.Group)
		}
		return pass(fmt.Sprintf("group %s exists (gid=%d)", g.Name, g.GID), fmt.Sprintf("gid=%d", g.GID))

	case "file_exists":
		_, _, _, ok := sb.FileMeta(c.Path)
		text, readErr := "", error(nil)
		if !ok {
			if t, err := readFile(c.Path); err == nil {
				ok = true
				text = t
			} else {
				readErr = err
			}
		}
		if c.Absent {
			if !ok {
				return pass("path absent", "absent")
			}
			return fail(fmt.Sprintf("%s still exists", c.Path), "present", "absent")
		}
		if !ok {
			return fail(fmt.Sprintf("%s does not exist", c.Path), "missing", c.Path)
		}
		if c.MinLines > 0 {
			if text == "" && readErr == nil {
				text, readErr = readFile(c.Path)
			}
			if readErr != nil {
				return fail(readErr.Error(), "unreadable", fmt.Sprintf(">= %d lines", c.MinLines))
			}
			lines := countLines(text)
			if lines < c.MinLines {
				return fail(fmt.Sprintf("%s has %d lines, need >= %d", c.Path, lines, c.MinLines), strconv.Itoa(lines), fmt.Sprintf(">= %d", c.MinLines))
			}
			return pass(fmt.Sprintf("exists (%d lines)", lines), strconv.Itoa(lines))
		}
		return pass("exists", c.Path)

	case "file_mode":
		m, _, _, ok := sb.FileMeta(c.Path)
		if !ok {
			return fail(fmt.Sprintf("%s missing", c.Path), "missing", c.Mode)
		}
		actual := fmt.Sprintf("%04o", m.Mode)
		want := c.Mode
		if len(want) == 3 {
			want = "0" + want
		}
		if actual == want {
			return pass("permissions matched ("+actual+")", actual)
		}
		return fail(fmt.Sprintf("mode=%s, want %s", actual, want), actual, want)

	case "file_owner":
		_, u, g, ok := sb.FileMeta(c.Path)
		if !ok {
			return fail(fmt.Sprintf("%s missing", c.Path), "missing", c.Owner)
		}
		actual := u + ":" + g
		if actual == c.Owner {
			return pass("owner matched ("+actual+")", actual)
		}
		return fail(fmt.Sprintf("owner=%s, want %s", actual, c.Owner), actual, c.Owner)

	case "file_contains":
		text, err := readFile(c.Path)
		if err != nil {
			return fail(err.Error(), "missing", c.Contains)
		}
		hit := strings.Contains(text, c.Contains)
		if c.Regex != "" {
			if re, rerr := regexp.Compile(c.Regex); rerr == nil {
				hit = re.MatchString(text)
			}
		}
		if c.Absent {
			if !hit {
				return pass("unwanted text absent", "absent")
			}
			return fail(fmt.Sprintf("%s still contains %q", c.Path, c.Contains), "present", "absent")
		}
		if hit {
			if c.MinLines > 0 && !c.Absent {
				lines := countLines(text)
				if lines < c.MinLines {
					return fail(fmt.Sprintf("%s has %d lines, need >= %d (preserve full config)", c.Path, lines, c.MinLines), strconv.Itoa(lines), fmt.Sprintf(">= %d", c.MinLines))
				}
			}
			return pass("content matched", c.Contains)
		}
		return fail(fmt.Sprintf("%s missing %q", c.Path, c.Contains), "not found", c.Contains)

	case "symlink_target":
		m, _, _, ok := sb.FileMeta(c.Path)
		if !ok || m.Symlink == "" {
			return fail(fmt.Sprintf("%s is not a symlink", c.Path), "not-link", c.Target)
		}
		if m.Symlink == c.Target {
			return pass("symlink target matched", m.Symlink)
		}
		return fail(fmt.Sprintf("target=%s, want %s", m.Symlink, c.Target), m.Symlink, c.Target)

	case "acl_contains":
		m, _, _, ok := sb.FileMeta(c.Path)
		if !ok {
			return fail(fmt.Sprintf("%s missing", c.Path), "missing", c.Contains)
		}
		for k, v := range m.ACLs {
			entry := k + ":" + v
			if strings.Contains(entry, c.Contains) {
				return pass("ACL matched: "+entry, entry)
			}
		}
		return fail(fmt.Sprintf("ACL missing %q on %s", c.Contains, c.Path), fmt.Sprintf("%v", m.ACLs), c.Contains)

	case "file_attr":
		m, _, _, ok := sb.FileMeta(c.Path)
		if !ok {
			return fail(fmt.Sprintf("%s missing", c.Path), "missing", c.Contains)
		}
		has := strings.Contains(m.Attrs, c.Contains)
		if c.Absent {
			if !has {
				return pass("attr absent", m.Attrs)
			}
			return fail(fmt.Sprintf("attr %q still set", c.Contains), m.Attrs, "absent")
		}
		if has {
			return pass("attr set ("+m.Attrs+")", m.Attrs)
		}
		return fail(fmt.Sprintf("attr %q not set", c.Contains), m.Attrs, c.Contains)

	case "service_active":
		u, ok := sb.GetUnit(c.Target)
		if !ok {
			return fail(fmt.Sprintf("unit %s not found", c.Target), "missing", "active")
		}
		want := "active"
		if c.Absent {
			want = "inactive"
		}
		if u.Active == want {
			return pass(fmt.Sprintf("%s is %s", u.Name, u.Active), u.Active)
		}
		return fail(fmt.Sprintf("%s is %s, want %s", u.Name, u.Active, want), u.Active, want)

	case "service_enabled":
		u, ok := sb.GetUnit(c.Target)
		if !ok {
			return fail(fmt.Sprintf("unit %s not found", c.Target), "missing", "enabled")
		}
		want := !c.Absent
		if u.Enabled == want {
			return pass(fmt.Sprintf("%s enabled=%v", u.Name, u.Enabled), fmt.Sprintf("%v", u.Enabled))
		}
		return fail(fmt.Sprintf("%s enabled=%v, want %v", u.Name, u.Enabled, want), fmt.Sprintf("%v", u.Enabled), fmt.Sprintf("%v", want))

	case "service_masked":
		u, ok := sb.GetUnit(c.Target)
		if !ok {
			return fail(fmt.Sprintf("unit %s not found", c.Target), "missing", "masked")
		}
		if u.LoadState == "masked" {
			return pass(u.Name+" is masked", u.LoadState)
		}
		return fail(fmt.Sprintf("%s loadState=%s, want masked", u.Name, u.LoadState), u.LoadState, "masked")

	case "process_absent":
		st := sb.StateSnapshot()
		for _, p := range st.Processes {
			if strings.Contains(p.Command, c.Target) {
				return fail(fmt.Sprintf("process %q still running (pid %d)", c.Target, p.PID), "running", "absent")
			}
		}
		return pass("process stopped", "absent")

	case "ufw_rule":
		st := sb.StateSnapshot()
		wantAct := strings.ToUpper(c.Action)
		for _, r := range st.UFWRules {
			matchTarget := strings.Contains(r.To, c.Target) || strings.Contains(r.From, c.Target)
			if matchTarget && (wantAct == "" || strings.Contains(r.Action, wantAct)) {
				return pass(fmt.Sprintf("UFW rule: %s %s from %s", r.Action, r.To, r.From), r.Action+" "+r.To)
			}
		}
		return fail(fmt.Sprintf("missing UFW rule for %s (%s)", c.Target, wantAct), "not found", wantAct+" "+c.Target)

	case "ufw_enabled":
		st := sb.StateSnapshot()
		if st.UFWEnabled {
			return pass("UFW is active", "active")
		}
		return fail("UFW is inactive", "inactive", "active")

	case "sysctl_value":
		st := sb.StateSnapshot()
		val := st.Sysctl[c.Key]
		if val == c.Equals {
			return pass(fmt.Sprintf("%s=%s", c.Key, val), val)
		}
		return fail(fmt.Sprintf("%s=%q, want %q", c.Key, val, c.Equals), val, c.Equals)

	case "lvm_vg":
		st := sb.StateSnapshot()
		if vg, ok := st.VGs[c.Target]; ok {
			return pass(fmt.Sprintf("VG %s exists (%dG)", vg.Name, vg.SizeGB), fmt.Sprintf("%dG", vg.SizeGB))
		}
		return fail(fmt.Sprintf("VG %s not found", c.Target), "missing", c.Target)

	case "lvm_lv":
		st := sb.StateSnapshot()
		for _, lv := range st.LVs {
			if lv.Name == c.Target || lv.Path == c.Target {
				return pass(fmt.Sprintf("LV %s exists (%dG)", lv.Path, lv.SizeGB), fmt.Sprintf("%dG", lv.SizeGB))
			}
		}
		return fail(fmt.Sprintf("LV %s not found", c.Target), "missing", c.Target)

	case "mount_exists":
		st := sb.StateSnapshot()
		for _, m := range st.Mounts {
			if m.Target == c.Path {
				return pass(fmt.Sprintf("%s mounted on %s", m.Source, m.Target), m.Source)
			}
		}
		return fail(fmt.Sprintf("nothing mounted on %s", c.Path), "unmounted", c.Path)

	case "cron_contains":
		st := sb.StateSnapshot()
		user := c.User
		if user == "" {
			user = "root"
		}
		joined := strings.Join(st.Crontabs[user], "\n")
		if strings.Contains(joined, c.Contains) {
			return pass("crontab matched", c.Contains)
		}
		return fail(fmt.Sprintf("crontab for %s missing %q", user, c.Contains), joined, c.Contains)

	case "package_installed":
		st := sb.StateSnapshot()
		p, ok := st.Packages[c.Target]
		inst := ok && p.Installed
		if c.Absent {
			if !inst {
				return pass("package absent/removed", "absent")
			}
			return fail(fmt.Sprintf("package %s is still installed", c.Target), "installed", "absent")
		}
		if inst {
			return pass(c.Target+" is installed", "installed")
		}
		return fail(fmt.Sprintf("package %s not installed", c.Target), "missing", "installed")

	case "container_running":
		st := sb.StateSnapshot()
		ct, ok := st.Containers[c.Target]
		if c.Absent {
			if !ok || !ct.Running {
				return pass("container not running", "stopped")
			}
			return fail(fmt.Sprintf("container %s still running", c.Target), "running", "stopped")
		}
		if ok && ct.Running {
			return pass(c.Target+" is running", ct.Status)
		}
		return fail(fmt.Sprintf("container %s not running", c.Target), "stopped", "running")

	case "sudoers_contains":
		files := []string{"/etc/sudoers"}
		if text, err := readFile("/etc/sudoers.d/" + c.User); err == nil && c.User != "" {
			if strings.Contains(text, c.Contains) {
				return pass("sudoers.d rule matched", c.Contains)
			}
		}
		for _, f := range files {
			if text, err := readFile(f); err == nil && strings.Contains(text, c.Contains) {
				return pass("sudoers rule matched", c.Contains)
			}
		}
		// Scan all files in /etc/sudoers.d
		out, _, _ := execCmd("cat /etc/sudoers.d/* 2>/dev/null")
		if strings.Contains(out, c.Contains) {
			return pass("sudoers.d rule matched", c.Contains)
		}
		return fail(fmt.Sprintf("sudoers missing %q", c.Contains), "not found", c.Contains)

	case "cmd_output":
		out, errb, code := execCmd(c.Command)
		actual := strings.TrimSpace(out)
		if actual == "" {
			actual = strings.TrimSpace(errb)
		}
		if c.Equals != "" && actual == c.Equals {
			return pass("command output matched", actual)
		}
		if c.Contains != "" && strings.Contains(actual, c.Contains) {
			return pass("command output contains expected", actual)
		}
		if c.Equals == "" && c.Contains == "" && code == 0 {
			return pass("command succeeded", actual)
		}
		return fail(fmt.Sprintf("cmd got %q (exit %d)", actual, code), actual, firstNonEmpty(c.Equals, c.Contains, "exit 0"))

	case "file_executable":
		m, _, _, ok := sb.FileMeta(c.Path)
		if !ok {
			return fail(path.Clean(c.Path)+" missing", "missing", "executable")
		}
		if m.Mode&0o111 != 0 {
			return pass("file is executable", fmt.Sprintf("%04o", m.Mode))
		}
		return fail(fmt.Sprintf("mode=%04o is not executable", m.Mode), fmt.Sprintf("%04o", m.Mode), "+x")

	default:
		if res, handled := runBehavioralCheckIO(c, sb, readFile, execCmd, pass, fail); handled {
			return res
		}
		return fail(fmt.Sprintf("unknown check kind %q", c.Kind), "", "")
	}
}

func finalize(res *Results, b *bank.Bank) {
	domIdx := map[string]int{}
	res.Domains = nil
	res.Earned, res.Total = 0, 0
	for _, q := range res.Questions {
		if q.ID == "" {
			continue
		}
		i, ok := domIdx[q.Domain]
		if !ok {
			i = len(res.Domains)
			domIdx[q.Domain] = i
			res.Domains = append(res.Domains, DomainResult{Domain: q.Domain})
		}
		res.Domains[i].Earned += q.Earned
		res.Domains[i].Total += q.Total
		res.Domains[i].QuestionCount++
		res.Earned += q.Earned
		res.Total += q.Total
	}
	if res.Total > 0 {
		res.PointsPercent = res.Earned * 100 / res.Total
	}
	weights := make([]int, len(res.Domains))
	usePoints := false
	for i, d := range res.Domains {
		if w := b.DomainWeights[d.Domain]; w > 0 {
			weights[i] = w
		} else {
			usePoints = true
			break
		}
	}
	if usePoints {
		for i, d := range res.Domains {
			weights[i] = d.Total
		}
	}
	sumW := 0
	for _, w := range weights {
		sumW += w
	}
	if sumW > 0 {
		score := new(big.Rat)
		for i, d := range res.Domains {
			if weights[i] == 0 || d.Total == 0 {
				continue
			}
			share := big.NewRat(int64(weights[i])*100, int64(sumW))
			res.Domains[i].WeightPct, _ = share.Float64()
			score.Add(score, new(big.Rat).Mul(share, big.NewRat(int64(d.Earned), int64(d.Total))))
		}
		res.Percent = int(new(big.Int).Quo(score.Num(), score.Denom()).Int64())
	}
	res.Passed = res.Percent >= res.PassingScore
}

func countLines(s string) int {
	trimmed := strings.TrimRight(s, "\n")
	if trimmed == "" {
		return 0
	}
	return strings.Count(trimmed, "\n") + 1
}

func firstNonEmpty(vals ...string) string {
	for _, v := range vals {
		if v != "" {
			return v
		}
	}
	return ""
}
