package session

import (
	"path/filepath"
	"testing"
	"time"
)

func TestRecordedAllValidModes(t *testing.T) {
	for _, m := range []Mode{ModeTraining, ModeMastery, ModeExam} {
		if !ValidMode(m) || !Recorded(m) {
			t.Fatalf("expected mode %q to be valid and recorded", m)
		}
	}
	if ValidMode("bogus") || Recorded("bogus") {
		t.Fatalf("expected bogus mode rejected")
	}
}

func TestRetryOfSeedPersistence(t *testing.T) {
	p := filepath.Join(t.TempDir(), "session.json")
	m, err := NewManager(p, time.Now)
	if err != nil {
		t.Fatal(err)
	}
	s, err := m.Start(StartParams{
		BankID: "foundations-root", Mode: ModeTraining, Seed: "112233", RetryOfSeed: "aabbcc",
		QuestionIDs: []string{"f001"},
	})
	if err != nil {
		t.Fatal(err)
	}
	if s.RetryOfSeed != "aabbcc" {
		t.Fatalf("expected retryOfSeed=aabbcc, got %q", s.RetryOfSeed)
	}
	if err := m.SetRetryOfSeed("ddeeff"); err != nil {
		t.Fatal(err)
	}
	if got := m.Snapshot().RetryOfSeed; got != "ddeeff" {
		t.Fatalf("expected updated retryOfSeed=ddeeff, got %q", got)
	}
}
