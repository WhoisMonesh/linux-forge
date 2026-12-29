package history

import (
	"encoding/json"
	"os"
	"path/filepath"
	"sort"
	"sync"
	"time"
)

type DomainScore struct {
	Domain string `json:"domain"`
	Earned int    `json:"earned"`
	Total  int    `json:"total"`
}

type Attempt struct {
	ID              string        `json:"id"`
	BankID          string        `json:"bankId"`
	Certification   string        `json:"certification"`
	Mode            string        `json:"mode"`
	Seed            string        `json:"seed"`
	At              time.Time     `json:"at"`
	DurationSeconds int           `json:"durationSeconds"`
	ElapsedSeconds  int           `json:"elapsedSeconds"`
	Percent         int           `json:"percent"`
	PointsPercent   int           `json:"pointsPercent"`
	Earned          int           `json:"earned"`
	Total           int           `json:"total"`
	PassingScore    int           `json:"passingScore"`
	Passed          bool          `json:"passed"`
	Domains         []DomainScore `json:"domains,omitempty"`
	FailedIDs       []string      `json:"failedIds,omitempty"`
}

type Store struct {
	mu       sync.Mutex
	path     string
	attempts []Attempt
}

func Open(path string) (*Store, error) {
	s := &Store{path: path, attempts: []Attempt{}}
	if raw, err := os.ReadFile(path); err == nil {
		_ = json.Unmarshal(raw, &s.attempts)
		if s.attempts == nil {
			s.attempts = []Attempt{}
		}
	}
	return s, nil
}

func (s *Store) saveLocked() error {
	if s.path == "" {
		return nil
	}
	_ = os.MkdirAll(filepath.Dir(s.path), 0o755)
	data, err := json.MarshalIndent(s.attempts, "", "  ")
	if err != nil {
		return err
	}
	tmp := s.path + ".tmp"
	if err := os.WriteFile(tmp, data, 0o644); err != nil {
		return err
	}
	return os.Rename(tmp, s.path)
}

func (s *Store) Record(a Attempt) error {
	s.mu.Lock()
	defer s.mu.Unlock()
	if a.ID == "" {
		a.ID = a.BankID + "-" + a.Seed + "-" + a.At.Format("20060102150405")
	}
	s.attempts = append([]Attempt{a}, s.attempts...)
	return s.saveLocked()
}

func (s *Store) List() []Attempt {
	s.mu.Lock()
	defer s.mu.Unlock()
	out := make([]Attempt, len(s.attempts))
	copy(out, s.attempts)
	return out
}

func (s *Store) Import(incoming []Attempt) (int, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	seen := map[string]bool{}
	for _, a := range s.attempts {
		seen[a.ID] = true
	}
	added := 0
	for _, a := range incoming {
		if a.ID == "" || seen[a.ID] {
			continue
		}
		seen[a.ID] = true
		s.attempts = append(s.attempts, a)
		added++
	}
	sort.Slice(s.attempts, func(i, j int) bool { return s.attempts[i].At.After(s.attempts[j].At) })
	return added, s.saveLocked()
}

func (s *Store) Clear() error {
	s.mu.Lock()
	defer s.mu.Unlock()
	s.attempts = []Attempt{}
	return s.saveLocked()
}

func (s *Store) WeakDomains(bankID string) map[string]float64 {
	s.mu.Lock()
	defer s.mu.Unlock()
	type agg struct{ e, t int }
	by := map[string]*agg{}
	for _, a := range s.attempts {
		if bankID != "" && a.BankID != bankID {
			continue
		}
		for _, d := range a.Domains {
			if by[d.Domain] == nil {
				by[d.Domain] = &agg{}
			}
			by[d.Domain].e += d.Earned
			by[d.Domain].t += d.Total
		}
	}
	out := map[string]float64{}
	for k, x := range by {
		if x.t > 0 {
			out[k] = float64(x.e) / float64(x.t)
		}
	}
	return out
}

type Analytics struct {
	TotalAttempts int            `json:"totalAttempts"`
	PassCount     int            `json:"passCount"`
	PassRate      int            `json:"passRate"`
	CurrentStreak int            `json:"currentStreak"`
	BestScore     int            `json:"bestScore"`
	AvgScore      int            `json:"avgScore"`
	ByBank        map[string]int `json:"byBank"`
	RecentTrend   []int          `json:"recentTrend"`
}

func (s *Store) Analytics() Analytics {
	s.mu.Lock()
	defer s.mu.Unlock()
	an := Analytics{TotalAttempts: len(s.attempts), ByBank: map[string]int{}, RecentTrend: []int{}}
	if len(s.attempts) == 0 {
		return an
	}
	sum := 0
	for i, a := range s.attempts {
		an.ByBank[a.BankID]++
		sum += a.Percent
		if a.Percent > an.BestScore {
			an.BestScore = a.Percent
		}
		if a.Passed {
			an.PassCount++
		}
		if i == an.CurrentStreak && a.Passed {
			an.CurrentStreak++
		}
	}
	an.AvgScore = sum / len(s.attempts)
	an.PassRate = an.PassCount * 100 / len(s.attempts)
	limit := min(12, len(s.attempts))
	for i := limit - 1; i >= 0; i-- {
		an.RecentTrend = append(an.RecentTrend, s.attempts[i].Percent)
	}
	return an
}
