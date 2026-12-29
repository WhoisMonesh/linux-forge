package history

import (
	"sort"
	"time"
)

// SRSItem represents a task scheduled for spaced-repetition review.
type SRSItem struct {
	BankID       string    `json:"bankId"`
	QuestionID   string    `json:"questionId"`
	LastSeen     time.Time `json:"lastSeen"`
	NextDue      time.Time `json:"nextDue"`
	IntervalDays int       `json:"intervalDays"`
	Streak       int       `json:"streak"`
	Due          bool      `json:"due"`
	Reason       string    `json:"reason"`
}

var srsIntervals = []int{1, 3, 7, 14, 30}

// DueItems computes a spaced-repetition review schedule from attempt history.
// Any failed task ID is scheduled at interval 1d (immediately due if >1d old or
// marked "needs retry" right away); repeated passes lengthen the interval.
func (s *Store) DueItems(now time.Time) []SRSItem {
	s.mu.Lock()
	defer s.mu.Unlock()

	type stat struct {
		bankID   string
		qid      string
		lastSeen time.Time
		streak   int
		failed   bool
	}
	byKey := map[string]*stat{}

	// Iterate oldest -> newest so streaks accumulate chronologically.
	for i := len(s.attempts) - 1; i >= 0; i-- {
		a := s.attempts[i]
		for _, qid := range a.FailedIDs {
			k := a.BankID + "/" + qid
			st, ok := byKey[k]
			if !ok {
				st = &stat{bankID: a.BankID, qid: qid}
				byKey[k] = st
			}
			st.lastSeen = a.At
			st.streak = 0
			st.failed = true
		}
		if a.Passed && len(a.FailedIDs) == 0 {
			for k, st := range byKey {
				if st.bankID == a.BankID {
					st.lastSeen = a.At
					st.streak++
					st.failed = false
					byKey[k] = st
				}
			}
		}
	}

	out := []SRSItem{}
	for _, st := range byKey {
		idx := st.streak
		if idx >= len(srsIntervals) {
			idx = len(srsIntervals) - 1
		}
		interval := srsIntervals[idx]
		nextDue := st.lastSeen.Add(time.Duration(interval) * 24 * time.Hour)
		due := st.failed || !now.Before(nextDue)
		reason := "Scheduled review interval reached"
		if st.failed {
			reason = "Missed in last attempt — retry with fresh seed"
			nextDue = st.lastSeen
		}
		out = append(out, SRSItem{
			BankID:       st.bankID,
			QuestionID:   st.qid,
			LastSeen:     st.lastSeen,
			NextDue:      nextDue,
			IntervalDays: interval,
			Streak:       st.streak,
			Due:          due,
			Reason:       reason,
		})
	}
	sort.Slice(out, func(i, j int) bool {
		if out[i].Due != out[j].Due {
			return out[i].Due
		}
		return out[i].NextDue.Before(out[j].NextDue)
	})
	return out
}
