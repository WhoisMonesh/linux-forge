package session

import (
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"sync"
	"time"
)

type State string
type Mode string

const (
	StateIdle    State = "idle"
	StateRunning State = "running"
	StateEnded   State = "ended"

	ModeTraining Mode = "training"
	ModeMastery  Mode = "mastery"
	ModeExam     Mode = "exam"
)

var (
	ErrAlreadyRunning = errors.New("a session is already running")
	ErrNotRunning     = errors.New("no session is currently running")
	ErrHelpLocked     = errors.New("hints, solutions, and live checks are only available in training mode")
	ErrExpired        = errors.New("session time has expired")
)

const FocusGapCap = 90 * time.Second

type Session struct {
	Status      State                        `json:"state"`
	BankID      string                       `json:"bankId,omitempty"`
	BankTitle   string                       `json:"bankTitle,omitempty"`
	ExamType    string                       `json:"examType,omitempty"`
	Mode        Mode                         `json:"mode,omitempty"`
	Seed        string                       `json:"seed,omitempty"`
	RetryOfSeed string                       `json:"retryOfSeed,omitempty"`
	PoolDigest  string                       `json:"poolDigest,omitempty"`
	QuestionIDs []string                     `json:"questionIds,omitempty"`
	Params      map[string]map[string]string `json:"params,omitempty"`
	Answers     map[string][]int             `json:"answers,omitempty"`
	StartedAt   time.Time                    `json:"startedAt,omitempty"`
	EndedAt     time.Time                    `json:"endedAt,omitempty"`
	Duration    time.Duration                `json:"durationSeconds"`
	TimeSpent   map[string]int               `json:"timeSpent,omitempty"`
	ActiveQID   string                       `json:"activeQid,omitempty"`
	ActiveSince time.Time                    `json:"activeSince,omitempty"`
}

func ValidMode(mode Mode) bool {
	return mode == ModeTraining || mode == ModeMastery || mode == ModeExam
}

// Recorded returns true for all valid modes (training, mastery, and exam).
func Recorded(mode Mode) bool {
	return ValidMode(mode)
}

func (s Session) HelpAllowed() bool { return s.Mode == ModeTraining }
func (s Session) Remaining(now time.Time) time.Duration {
	if s.Status != StateRunning || s.Duration <= 0 {
		return 0
	}
	if rem := s.Duration - now.Sub(s.StartedAt); rem > 0 {
		return rem
	}
	return 0
}
func (s Session) Expired(now time.Time) bool {
	return s.Status == StateRunning && s.Duration > 0 && now.Sub(s.StartedAt) >= s.Duration
}

type Manager struct {
	mu   sync.Mutex
	path string
	now  func() time.Time
	cur  Session
}

func NewManager(path string, now func() time.Time) (*Manager, error) {
	if now == nil {
		now = time.Now
	}
	m := &Manager{path: path, now: now, cur: Session{Status: StateIdle}}
	if raw, err := os.ReadFile(path); err == nil {
		var loaded Session
		if json.Unmarshal(raw, &loaded) == nil && loaded.Status != "" {
			m.cur = loaded
		}
	}
	return m, nil
}

func (m *Manager) saveLocked() error {
	if m.path == "" {
		return nil
	}
	_ = os.MkdirAll(filepath.Dir(m.path), 0o755)
	data, err := json.MarshalIndent(m.cur, "", "  ")
	if err != nil {
		return err
	}
	tmp := m.path + ".tmp"
	if err := os.WriteFile(tmp, data, 0o644); err != nil {
		return err
	}
	return os.Rename(tmp, m.path)
}

func (m *Manager) Snapshot() Session {
	m.mu.Lock()
	defer m.mu.Unlock()
	cp := m.cur
	if cp.TimeSpent != nil {
		ts := make(map[string]int, len(cp.TimeSpent))
		for k, v := range cp.TimeSpent {
			ts[k] = v
		}
		cp.TimeSpent = ts
	}
	if cp.Answers != nil {
		an := make(map[string][]int, len(cp.Answers))
		for k, v := range cp.Answers {
			an[k] = append([]int(nil), v...)
		}
		cp.Answers = an
	}
	return cp
}

type StartParams struct {
	BankID, BankTitle, ExamType, Seed, RetryOfSeed, PoolDigest string
	Mode                                                       Mode
	QuestionIDs                                                []string
	Params                                                     map[string]map[string]string
	Duration                                                   time.Duration
}

func (m *Manager) Start(p StartParams) (Session, error) {
	m.mu.Lock()
	defer m.mu.Unlock()
	if m.cur.Status == StateRunning {
		return m.cur, ErrAlreadyRunning
	}
	if !ValidMode(p.Mode) {
		return Session{}, fmt.Errorf("invalid mode %q", p.Mode)
	}
	m.cur = Session{
		Status: StateRunning, BankID: p.BankID, BankTitle: p.BankTitle, ExamType: p.ExamType,
		Mode: p.Mode, Seed: p.Seed, RetryOfSeed: p.RetryOfSeed, PoolDigest: p.PoolDigest,
		QuestionIDs: append([]string(nil), p.QuestionIDs...), Params: p.Params,
		Answers: map[string][]int{}, StartedAt: m.now().UTC(), Duration: p.Duration, TimeSpent: map[string]int{},
	}
	return m.cur, m.saveLocked()
}

func (m *Manager) SetRetryOfSeed(seed string) error {
	m.mu.Lock()
	defer m.mu.Unlock()
	if m.cur.Status != StateRunning {
		return ErrNotRunning
	}
	m.cur.RetryOfSeed = seed
	return m.saveLocked()
}

func (m *Manager) Focus(qid string) error {
	m.mu.Lock()
	defer m.mu.Unlock()
	if m.cur.Status != StateRunning {
		return ErrNotRunning
	}
	now := m.now().UTC()
	if m.cur.Expired(now) {
		return ErrExpired
	}
	m.flushLocked(now)
	m.cur.ActiveQID = qid
	m.cur.ActiveSince = now
	return m.saveLocked()
}

func (m *Manager) flushLocked(now time.Time) {
	if m.cur.ActiveQID == "" || m.cur.ActiveSince.IsZero() {
		return
	}
	gap := now.Sub(m.cur.ActiveSince)
	if gap > FocusGapCap {
		gap = FocusGapCap
	}
	if secs := int(gap.Seconds()); secs > 0 {
		if m.cur.TimeSpent == nil {
			m.cur.TimeSpent = map[string]int{}
		}
		m.cur.TimeSpent[m.cur.ActiveQID] += secs
	}
	m.cur.ActiveSince = now
}

func (m *Manager) Answer(qid string, selected []int) error {
	m.mu.Lock()
	defer m.mu.Unlock()
	if m.cur.Status != StateRunning {
		return ErrNotRunning
	}
	if m.cur.Expired(m.now().UTC()) {
		return ErrExpired
	}
	if m.cur.Answers == nil {
		m.cur.Answers = map[string][]int{}
	}
	m.cur.Answers[qid] = append([]int(nil), selected...)
	return m.saveLocked()
}

func (m *Manager) End() (Session, error) {
	m.mu.Lock()
	defer m.mu.Unlock()
	if m.cur.Status != StateRunning {
		return m.cur, ErrNotRunning
	}
	now := m.now().UTC()
	m.flushLocked(now)
	m.cur.Status = StateEnded
	m.cur.EndedAt = now
	return m.cur, m.saveLocked()
}

func (m *Manager) Reset() error {
	m.mu.Lock()
	defer m.mu.Unlock()
	m.cur = Session{Status: StateIdle}
	return m.saveLocked()
}
