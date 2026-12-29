package bank

import (
	"bytes"
	"crypto/sha256"
	"encoding/binary"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"text/template"
	"time"
)

const (
	TypeHandsOn = "hands-on"
	TypeMCQ     = "mcq"
	RuntimeDir  = "runtime"
	PrivateDir  = "private"
)

type Bank struct {
	ID            string            `json:"id"`
	Title         string            `json:"title"`
	Certification string            `json:"certification"`
	Track         string            `json:"track,omitempty"`
	Level         string            `json:"level,omitempty"`
	Description   string            `json:"description,omitempty"`
	ExamType      string            `json:"examType"`
	Duration      time.Duration     `json:"-"`
	DurationRaw   string            `json:"duration"`
	MasteryRaw    string            `json:"masteryDuration,omitempty"`
	MasteryDur    time.Duration     `json:"-"`
	PassingScore  int               `json:"passingScore"`
	OSVersion     string            `json:"osVersion,omitempty"`
	ExamLength    int               `json:"examLength,omitempty"`
	DomainWeights map[string]int    `json:"domainWeights,omitempty"`
	Environment   Environment       `json:"environment"`
	Questions     []Question        `json:"questions"`
	Dir           string            `json:"-"`
	Metadata      map[string]string `json:"metadata,omitempty"`
}

type Environment struct {
	Provider    string `json:"provider"`
	Distro      string `json:"distro,omitempty"`
	Hostname    string `json:"hostname,omitempty"`
	DefaultUser string `json:"defaultUser,omitempty"`
}

type ParamSpec struct {
	Type    string   `json:"type"`
	Choices []string `json:"choices,omitempty"`
	Min     int      `json:"min,omitempty"`
	Max     int      `json:"max,omitempty"`
	Prefix  string   `json:"prefix,omitempty"`
}

type Question struct {
	ID            string               `json:"id"`
	Title         string               `json:"title"`
	Domain        string               `json:"domain"`
	Difficulty    string               `json:"difficulty,omitempty"`
	Weight        int                  `json:"weight"`
	TargetSeconds int                  `json:"targetSeconds,omitempty"`
	StartUser     string               `json:"startUser,omitempty"`
	Hostname      string               `json:"hostname,omitempty"`
	Params        map[string]ParamSpec `json:"params,omitempty"`
	Docs          []DocLink            `json:"docs,omitempty"`
	Tags          []string             `json:"tags,omitempty"`
	Options       []string             `json:"options,omitempty"`
	Correct       []int                `json:"correct,omitempty"`
	Multi         bool                 `json:"multi,omitempty"`
}

type DocLink struct {
	Label string `json:"label"`
	URL   string `json:"url"`
}

type CheckSpec struct {
	ID       string            `json:"id"`
	Desc     string            `json:"desc"`
	Points   int               `json:"points"`
	Kind     string            `json:"kind"`
	Target   string            `json:"target,omitempty"`
	Path     string            `json:"path,omitempty"`
	User     string            `json:"user,omitempty"`
	Group    string            `json:"group,omitempty"`
	Owner    string            `json:"owner,omitempty"`
	Mode     string            `json:"mode,omitempty"`
	Shell    string            `json:"shell,omitempty"`
	UID      int               `json:"uid,omitempty"`
	Equals   string            `json:"equals,omitempty"`
	Contains string            `json:"contains,omitempty"`
	Regex    string            `json:"regex,omitempty"`
	Command  string            `json:"command,omitempty"`
	Expect   string            `json:"expect,omitempty"`
	Absent   bool              `json:"absent,omitempty"`
	MinLines int               `json:"minLines,omitempty"`
	Port     int               `json:"port,omitempty"`
	Proto    string            `json:"proto,omitempty"`
	Action   string            `json:"action,omitempty"`
	Key      string            `json:"key,omitempty"`
	Section  string            `json:"section,omitempty"`
	URL      string            `json:"url,omitempty"`
	Status   int               `json:"status,omitempty"`
	Why      string            `json:"why,omitempty"`
	Params   map[string]string `json:"-"`
}

func LoadBank(bankDir string) (*Bank, error) {
	path := filepath.Join(bankDir, "exam.json")
	raw, err := os.ReadFile(path)
	if err != nil {
		return nil, fmt.Errorf("bank: read %s: %w", path, err)
	}
	var b Bank
	if err := json.Unmarshal(raw, &b); err != nil {
		return nil, fmt.Errorf("bank: parse %s: %w", path, err)
	}
	if b.ID == "" {
		b.ID = filepath.Base(bankDir)
	}
	if b.ExamType == "" {
		b.ExamType = TypeHandsOn
	}
	dur, err := time.ParseDuration(b.DurationRaw)
	if err != nil {
		return nil, fmt.Errorf("bank %s: invalid duration %q: %w", b.ID, b.DurationRaw, err)
	}
	b.Duration = dur
	if b.MasteryRaw != "" {
		md, err := time.ParseDuration(b.MasteryRaw)
		if err != nil {
			return nil, fmt.Errorf("bank %s: invalid masteryDuration %q: %w", b.ID, b.MasteryRaw, err)
		}
		b.MasteryDur = md
	} else {
		b.MasteryDur = dur / 2
	}
	if b.Environment.Provider == "" {
		b.Environment.Provider = "sandbox"
	}
	if b.Environment.Distro == "" {
		b.Environment.Distro = "Ubuntu 24.04 LTS (Linux 6.8)"
	}
	if b.Environment.Hostname == "" {
		b.Environment.Hostname = "srv-prod-01"
	}
	if b.Environment.DefaultUser == "" {
		b.Environment.DefaultUser = "root"
	}
	b.Dir = bankDir
	return &b, nil
}

func LoadCatalog(rootDir string) ([]*Bank, error) {
	entries, err := os.ReadDir(rootDir)
	if err != nil {
		return nil, fmt.Errorf("bank: read catalog %s: %w", rootDir, err)
	}
	var out []*Bank
	for _, e := range entries {
		if !e.IsDir() || strings.HasPrefix(e.Name(), "_") || strings.HasPrefix(e.Name(), ".") {
			continue
		}
		dir := filepath.Join(rootDir, e.Name())
		if _, err := os.Stat(filepath.Join(dir, "exam.json")); err != nil {
			continue
		}
		b, err := LoadBank(dir)
		if err != nil {
			return nil, err
		}
		out = append(out, b)
	}
	sort.Slice(out, func(i, j int) bool { return out[i].ID < out[j].ID })
	return out, nil
}

func (b *Bank) FindQuestion(qid string) (Question, bool) {
	for _, q := range b.Questions {
		if q.ID == qid {
			return q, true
		}
	}
	return Question{}, false
}

func (b *Bank) RuntimePath(qid string, elem ...string) string {
	return filepath.Join(append([]string{b.Dir, RuntimeDir, qid}, elem...)...)
}

func (b *Bank) PrivatePath(qid string, elem ...string) string {
	return filepath.Join(append([]string{b.Dir, PrivateDir, qid}, elem...)...)
}

func (b *Bank) PoolDigest() string {
	h := sha256.New()
	for _, q := range b.Questions {
		fmt.Fprintf(h, "%s:%s\n", q.ID, q.Domain)
	}
	return hex.EncodeToString(h.Sum(nil))[:12]
}

func ResolveParams(seed string, q Question) map[string]string {
	out := make(map[string]string, len(q.Params))
	keys := make([]string, 0, len(q.Params))
	for k := range q.Params {
		keys = append(keys, k)
	}
	sort.Strings(keys)
	for _, k := range keys {
		spec := q.Params[k]
		sum := sha256.Sum256([]byte(seed + "\x00" + q.ID + "\x00" + k))
		n := binary.BigEndian.Uint64(sum[:8])
		switch spec.Type {
		case "choice":
			if len(spec.Choices) > 0 {
				out[k] = spec.Choices[n%uint64(len(spec.Choices))]
			}
		case "int", "port":
			span := spec.Max - spec.Min + 1
			if span <= 0 {
				out[k] = fmt.Sprintf("%d", spec.Min)
			} else {
				out[k] = fmt.Sprintf("%d", spec.Min+int(n%uint64(span)))
			}
		case "slug":
			suffix := hex.EncodeToString(sum[8:10])
			if spec.Prefix != "" {
				out[k] = spec.Prefix + "-" + suffix
			} else {
				out[k] = "srv-" + suffix
			}
		default:
			if len(spec.Choices) > 0 {
				out[k] = spec.Choices[n%uint64(len(spec.Choices))]
			}
		}
	}
	return out
}

func RenderText(src string, params map[string]string) (string, error) {
	if len(params) == 0 || !strings.Contains(src, "{{") {
		return src, nil
	}
	tpl, err := template.New("q").Option("missingkey=zero").Parse(src)
	if err != nil {
		return "", err
	}
	var buf bytes.Buffer
	if err := tpl.Execute(&buf, params); err != nil {
		return "", err
	}
	return buf.String(), nil
}

func (b *Bank) ReadQuestionMarkdown(qid string, params map[string]string) (string, error) {
	raw, err := os.ReadFile(b.RuntimePath(qid, "question.md"))
	if err != nil {
		raw, err = os.ReadFile(b.PrivatePath(qid, "question.md"))
		if err != nil {
			return "", err
		}
	}
	return RenderText(string(raw), params)
}

func (b *Bank) ReadSetupScript(qid string, params map[string]string) (string, bool, error) {
	raw, err := os.ReadFile(b.RuntimePath(qid, "setup.sh"))
	if err != nil {
		if os.IsNotExist(err) {
			return "", false, nil
		}
		return "", false, err
	}
	rendered, err := RenderText(string(raw), params)
	return rendered, true, err
}

func (b *Bank) ReadSolution(qid string, params map[string]string) (string, error) {
	raw, err := os.ReadFile(b.PrivatePath(qid, "solution.md"))
	if err != nil {
		return "", err
	}
	return RenderText(string(raw), params)
}

func (b *Bank) ReadHints(qid string, params map[string]string) ([]string, error) {
	raw, err := os.ReadFile(b.PrivatePath(qid, "hints.md"))
	if err != nil {
		if os.IsNotExist(err) {
			return nil, nil
		}
		return nil, err
	}
	rendered, err := RenderText(string(raw), params)
	if err != nil {
		return nil, err
	}
	var out []string
	for _, p := range strings.Split(strings.ReplaceAll(rendered, "\r\n", "\n"), "\n---\n") {
		if t := strings.TrimSpace(p); t != "" {
			out = append(out, t)
		}
	}
	return out, nil
}

func (b *Bank) ReadChecks(qid string, params map[string]string) ([]CheckSpec, error) {
	raw, err := os.ReadFile(b.PrivatePath(qid, "checks.json"))
	if err != nil {
		return nil, err
	}
	rendered, err := RenderText(string(raw), params)
	if err != nil {
		return nil, err
	}
	var checks []CheckSpec
	if err := json.Unmarshal([]byte(rendered), &checks); err != nil {
		return nil, fmt.Errorf("bank %s/%s: parse checks.json: %w", b.ID, qid, err)
	}
	for i := range checks {
		checks[i].Params = params
	}
	return checks, nil
}

func (b *Bank) ReadTips() (string, bool) {
	raw, err := os.ReadFile(filepath.Join(b.Dir, "tips.md"))
	if err != nil {
		return "", false
	}
	return string(raw), true
}

func (b *Bank) HasTips() bool {
	_, err := os.Stat(filepath.Join(b.Dir, "tips.md"))
	return err == nil
}
