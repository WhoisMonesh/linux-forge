package main

import (
	"flag"
	"log"
	"net/http"
	"os"

	"linux-forge/internal/server"
)

func main() {
	addr := flag.String("addr", envOr("LF_ADDR", ":8091"), "HTTP listen address")
	banksDir := flag.String("banks", envOr("LF_BANKS", "banks"), "Path to lab/exam banks directory")
	stateDir := flag.String("state", envOr("LF_STATE", ".data"), "Path to persistent state/sandbox directory")
	staticDir := flag.String("static", envOr("LF_STATIC", "web/dist"), "Path to built React UI directory")
	workers := flag.Int("workers", 4, "Parallel grading worker count")
	profile := flag.String("profile", envOr("LF_PROFILE", "sandbox"), "Runtime profile (sandbox|docker)")
	flag.Parse()

	srv, err := server.New(server.Config{
		BanksDir:     *banksDir,
		StateDir:     *stateDir,
		StaticDir:    *staticDir,
		GradeWorkers: *workers,
		Profile:      *profile,
	})
	if err != nil {
		log.Fatalf("linux-forge startup failed: %v", err)
	}
	log.Printf("linux-forge listening on http://localhost%s (banks=%s, state=%s, profile=%s)", *addr, *banksDir, *stateDir, *profile)
	if err := http.ListenAndServe(*addr, srv.Handler()); err != nil {
		log.Fatal(err)
	}
}

func envOr(k, fallback string) string {
	if v := os.Getenv(k); v != "" {
		return v
	}
	return fallback
}
