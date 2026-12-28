package server

import (
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"path/filepath"
	"testing"

	"linux-forge/internal/bank"
)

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
