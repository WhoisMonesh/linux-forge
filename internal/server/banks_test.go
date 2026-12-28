package server

import (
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
