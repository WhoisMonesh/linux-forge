package history

import (
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

func TestOpenAndClearMarshalEmptyArray(t *testing.T) {
	p := filepath.Join(t.TempDir(), "history.json")
	st, err := Open(p)
	if err != nil {
		t.Fatal(err)
	}
	if err := st.Clear(); err != nil {
		t.Fatal(err)
	}
	raw, err := os.ReadFile(p)
	if err != nil {
		t.Fatal(err)
	}
	if strings.TrimSpace(string(raw)) != "[]" {
		t.Fatalf("expected [] in history.json, got %q", string(raw))
	}
	if err := st.Record(Attempt{
		BankID: "foundations-root", Mode: "training", Seed: "abc123", At: time.Now().UTC(),
		Percent: 50, FailedIDs: []string{"f001", "f002"},
	}); err != nil {
		t.Fatal(err)
	}
	list := st.List()
	if len(list) != 1 || len(list[0].FailedIDs) != 2 {
		t.Fatalf("expected persisted FailedIDs, got %+v", list)
	}
}
