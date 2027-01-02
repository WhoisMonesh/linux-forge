package updater

import (
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"testing"
)

func TestCheckDetectsNewerCommitAndChangelog(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		_ = json.NewEncoder(w).Encode([]map[string]any{
			{"sha": "bbb222233334444", "commit": map[string]any{"message": "feat: add OTA updater\nmore body", "author": map[string]any{"name": "Dev", "date": "2026-12-29T10:00:00Z"}}},
			{"sha": "aaa111122223333", "commit": map[string]any{"message": "chore: previous commit", "author": map[string]any{"name": "Dev", "date": "2026-12-28T10:00:00Z"}}},
		})
	}))
	defer srv.Close()

	t.Setenv("LF_COMMIT", "aaa1111")
	m := New(Config{Repo: "WhoisMonesh/linux-forge", Branch: "dev", Profile: "sandbox"})
	m.apiBase = srv.URL

	st := m.Check()
	if !st.UpdateAvailable {
		t.Fatalf("expected UpdateAvailable=true, got %+v", st)
	}
	if st.LatestCommit != "bbb2222" {
		t.Fatalf("expected latest bbb2222, got %s", st.LatestCommit)
	}
	if len(st.Changelog) != 1 || st.Changelog[0].Message != "feat: add OTA updater" {
		t.Fatalf("unexpected changelog: %+v", st.Changelog)
	}
	if !st.CanSelfUpdate {
		t.Fatalf("expected sandbox profile CanSelfUpdate=true")
	}

	m.Dismiss("bbb2222")
	if st2 := m.Check(); st2.DismissedCommit != "bbb2222" {
		t.Fatalf("expected dismissedCommit=bbb2222, got %q", st2.DismissedCommit)
	}
}

func TestContainerProfileUsesManualCommand(t *testing.T) {
	m := New(Config{Repo: "WhoisMonesh/linux-forge", Branch: "main", Profile: "apple"})
	res := m.Apply()
	if res.OK || res.ManualCommand == "" {
		t.Fatalf("expected manualCommand for apple profile, got %+v", res)
	}
}

func TestPreviewOTAMode(t *testing.T) {
	t.Setenv("LF_COMMIT", "0000000")
	m := New(Config{Repo: "WhoisMonesh/linux-forge", Branch: "main", Profile: "sandbox"})
	m.apiBase = "http://127.0.0.1:1" // unreachable
	st := m.Check()
	if !st.UpdateAvailable || len(st.Changelog) == 0 {
		t.Fatalf("expected preview OTA update when LF_COMMIT=0000000, got %+v", st)
	}
}

func TestCheckDetectsNewerReleaseVersion(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if r.URL.Path == "/repos/WhoisMonesh/linux-forge/releases/latest" {
			_ = json.NewEncoder(w).Encode(map[string]any{
				"tag_name": "v0.9.0",
				"html_url": "https://github.com/WhoisMonesh/linux-forge/releases/tag/v0.9.0",
			})
			return
		}
		_ = json.NewEncoder(w).Encode([]map[string]any{
			{"sha": "ccc333344445555", "commit": map[string]any{"message": "release v0.9.0", "author": map[string]any{"name": "Dev", "date": "2026-12-30T10:00:00Z"}}},
		})
	}))
	defer srv.Close()

	t.Setenv("LF_VERSION", "0.7.0")
	t.Setenv("LF_COMMIT", "dev")
	m := New(Config{Repo: "WhoisMonesh/linux-forge", Branch: "main", Profile: "sandbox"})
	m.apiBase = srv.URL

	st := m.Check()
	if !st.UpdateAvailable || st.LatestVersion != "0.9.0" || st.UpdateReason != "release" {
		t.Fatalf("expected newer release 0.9.0 update, got %+v", st)
	}
}

func TestCheckStableIgnoresSameVersionCommits(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if r.URL.Path == "/repos/WhoisMonesh/linux-forge/releases/latest" {
			_ = json.NewEncoder(w).Encode(map[string]any{
				"tag_name": "v0.7.1",
				"html_url": "https://github.com/WhoisMonesh/linux-forge/releases/tag/v0.7.1",
			})
			return
		}
		_ = json.NewEncoder(w).Encode([]map[string]any{
			{"sha": "bbb222233334444", "commit": map[string]any{"message": "ci: update workflow", "author": map[string]any{"name": "Dev", "date": "2027-01-02T10:00:00Z"}}},
		})
	}))
	defer srv.Close()

	t.Setenv("LF_VERSION", "0.7.1")
	t.Setenv("LF_COMMIT", "aaa1111")
	m := New(Config{Repo: "WhoisMonesh/linux-forge", Branch: "main", Profile: "sandbox"})
	m.apiBase = srv.URL

	st := m.Check()
	if st.UpdateAvailable {
		t.Fatalf("expected stable main channel to ignore same-version commit, got %+v", st)
	}
}
