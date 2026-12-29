package main

import (
	"flag"
	"log"
	"net/http"
	"os"
	"os/exec"

	"linux-forge/internal/server"
	"linux-forge/internal/updater"
)

func main() {
	addr := flag.String("addr", envOr("LF_ADDR", ":8091"), "HTTP listen address")
	banksDir := flag.String("banks", envOr("LF_BANKS", "banks"), "Path to lab/exam banks directory")
	stateDir := flag.String("state", envOr("LF_STATE", ".data"), "Path to persistent state/sandbox directory")
	staticDir := flag.String("static", envOr("LF_STATIC", "web/dist"), "Path to built React UI directory")
	workers := flag.Int("workers", 4, "Parallel grading worker count")
	profile := flag.String("profile", envOr("LF_PROFILE", "sandbox"), "Runtime profile (sandbox|docker|lite|apple|full)")
	channel := flag.String("channel", envOr("LF_CHANNEL", updater.DefaultChannel), "OTA update channel (main|dev)")
	flag.Parse()

	activeProfile := *profile
	engine := "builtin-sandbox"
	if activeProfile == "docker" || activeProfile == "lite" || activeProfile == "apple" || activeProfile == "full" {
		if detected := detectContainerRuntime(); detected != "" {
			engine = detected
		} else {
			log.Printf("WARN: --profile=%s requested but no container runtime (orbstack/docker/podman/container) was found; falling back to built-in root sandbox", activeProfile)
			activeProfile = "sandbox"
		}
	}

	srv, err := server.New(server.Config{
		BanksDir:     *banksDir,
		StateDir:     *stateDir,
		StaticDir:    *staticDir,
		GradeWorkers: *workers,
		Profile:      activeProfile,
		Channel:      *channel,
	})
	if err != nil {
		log.Fatalf("linux-forge startup failed: %v", err)
	}
	log.Printf("linux-forge v%s (%s/%s) listening on http://localhost%s (banks=%s, state=%s, profile=%s, engine=%s)", updater.CurrentVersion(), *channel, updater.CurrentCommit(), *addr, *banksDir, *stateDir, activeProfile, engine)
	if err := http.ListenAndServe(*addr, srv.Handler()); err != nil {
		log.Fatal(err)
	}
}

func detectContainerRuntime() string {
	for _, bin := range []string{"orbctl", "docker", "podman", "container"} {
		if _, err := exec.LookPath(bin); err == nil {
			return bin
		}
	}
	return ""
}

func envOr(k, fallback string) string {
	if v := os.Getenv(k); v != "" {
		return v
	}
	return fallback
}
