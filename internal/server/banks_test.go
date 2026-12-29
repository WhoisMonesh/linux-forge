package server

import (
	"bytes"
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"path/filepath"
	"testing"

	"linux-forge/internal/bank"
)

func TestRetryFailedTasksUsesFreshSeedAndNames(t *testing.T) {
	srv, err := New(Config{
		BanksDir:     filepath.Join("..", "..", "banks"),
		StateDir:     t.TempDir(),
		GradeWorkers: 2,
		Profile:      "sandbox",
	})
	if err != nil {
		t.Fatal(err)
	}
	h := srv.Handler()
	body, _ := json.Marshal(map[string]any{
		"bankId":      "foundations-root",
		"mode":        "training",
		"seed":        "a1b2c3",
		"retryOfSeed": "a1b2c3",
		"questionIds": []string{"f001", "f002"},
	})
	req := httptest.NewRequest(http.MethodPost, "/api/session/start", bytes.NewReader(body))
	req.Header.Set("Content-Type", "application/json")
	rec := httptest.NewRecorder()
	h.ServeHTTP(rec, req)
	if rec.Code != http.StatusOK {
		t.Fatalf("start retry failed (%d): %s", rec.Code, rec.Body.String())
	}
	var startResp map[string]any
	if err := json.Unmarshal(rec.Body.Bytes(), &startResp); err != nil {
		t.Fatal(err)
	}
	newSeed, _ := startResp["seed"].(string)
	if newSeed == "" || newSeed == "a1b2c3" {
		t.Fatalf("expected fresh seed != a1b2c3, got %q", newSeed)
	}
	if int(startResp["questionCount"].(float64)) != 2 {
		t.Fatalf("expected 2 retry questions, got %v", startResp["questionCount"])
	}

	sreq := httptest.NewRequest(http.MethodGet, "/api/session", nil)
	srec := httptest.NewRecorder()
	h.ServeHTTP(srec, sreq)
	var snap map[string]any
	_ = json.Unmarshal(srec.Body.Bytes(), &snap)
	if snap["retryOfSeed"] != "a1b2c3" {
		t.Fatalf("expected retryOfSeed=a1b2c3, got %v", snap["retryOfSeed"])
	}
}

func TestCatalogLoadsAll30Banks(t *testing.T) {
	catalog, err := bank.LoadCatalog(filepath.Join("..", "..", "banks"))
	if err != nil {
		t.Fatal(err)
	}
	if len(catalog) != 30 {
		t.Fatalf("expected 30 banks, got %d", len(catalog))
	}
	total, handsOn, mcq := 0, 0, 0
	for _, b := range catalog {
		total += len(b.Questions)
		if b.ExamType == bank.TypeMCQ {
			mcq += len(b.Questions)
		} else {
			handsOn += len(b.Questions)
		}
	}
	if total != 7222 || handsOn != 7082 || mcq != 140 {
		t.Fatalf("unexpected counts: total=%d handsOn=%d mcq=%d", total, handsOn, mcq)
	}
}

func TestNewAPIEndpoints(t *testing.T) {
	srv, err := New(Config{
		BanksDir:     filepath.Join("..", "..", "banks"),
		StateDir:     t.TempDir(),
		GradeWorkers: 2,
		Profile:      "sandbox",
	})
	if err != nil {
		t.Fatal(err)
	}
	h := srv.Handler()
	for _, tc := range []struct {
		path string
		key  string
	}{
		{"/api/info", "uptimeSec"},
		{"/api/search?q=tmux&limit=5", "hits"},
		{"/api/recommendations", "recommendations"},
		{"/api/system/files", "files"},
		{"/api/system/audit", "entries"},
	} {
		req := httptest.NewRequest(http.MethodGet, tc.path, nil)
		rec := httptest.NewRecorder()
		h.ServeHTTP(rec, req)
		if rec.Code != http.StatusOK {
			t.Fatalf("%s returned %d: %s", tc.path, rec.Code, rec.Body.String())
		}
		var obj map[string]any
		if err := json.Unmarshal(rec.Body.Bytes(), &obj); err != nil {
			t.Fatalf("%s invalid json: %v", tc.path, err)
		}
		if _, ok := obj[tc.key]; !ok {
			t.Fatalf("%s missing key %q in %v", tc.path, tc.key, obj)
		}
	}
}
