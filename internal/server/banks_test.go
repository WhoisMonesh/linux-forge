package server

import (
	"context"
	"path/filepath"
	"regexp"
	"strings"
	"testing"

	"linux-forge/internal/bank"
	"linux-forge/internal/grader"
	"linux-forge/internal/linuxsim"
)

var bashBlockRe = regexp.MustCompile("(?s)```bash\\n(.*?)```")

func TestAllHandsOnLabsSolveCleanly(t *testing.T) {
	banksDir := filepath.Join("..", "..", "banks")
	catalog, err := bank.LoadCatalog(banksDir)
	if err != nil {
		t.Fatal(err)
	}
	if len(catalog) != 30 {
		t.Fatalf("expected 30 banks, got %d", len(catalog))
	}
	totalHandsOn := 0
	for _, b := range catalog {
		if b.ExamType != bank.TypeHandsOn {
			continue
		}
		b := b
		t.Run(b.ID, func(t *testing.T) {
			t.Parallel()
			for _, q := range b.Questions {
				sb, err := linuxsim.OpenSandbox(filepath.Join(t.TempDir(), "sb"), b.Environment.Hostname, "root")
				if err != nil {
					t.Fatal(err)
				}
				params := bank.ResolveParams("a1b2c3", q)
				if setup, has, err := b.ReadSetupScript(q.ID, params); err != nil {
					t.Fatalf("%s read setup: %v", q.ID, err)
				} else if has {
					_, sErr, sCode := sb.RunAsRoot(setup)
					if sCode != 0 || strings.Contains(sErr, "command not found") {
						t.Fatalf("%s setup.sh failed (exit=%d): %s", q.ID, sCode, sErr)
					}
				}

				// 1. Pre-check MUST NOT already pass before candidate solves the lab!
				pre := grader.Grade(context.Background(), b, []string{q.ID}, grader.Options{
					Workers: 1, Sandbox: sb,
					Params: map[string]map[string]string{q.ID: params}, Mode: "training", Seed: "a1b2c3",
				})
				if pre.Questions[0].Verdict == "correct" {
					t.Errorf("%s ALREADY PASSES before running solution (free pass!)", q.ID)
					continue
				}

				// 2. Solution MUST execute cleanly with exit 0 and zero "command not found"!
				sol, err := b.ReadSolution(q.ID, params)
				if err != nil {
					t.Errorf("%s read solution: %v", q.ID, err)
					continue
				}
				m := bashBlockRe.FindStringSubmatch(sol)
				if m == nil {
					t.Errorf("%s no bash block in solution", q.ID)
					continue
				}
				cmd := strings.TrimSpace(m[1])
				_, solErr, solCode := sb.RunAsRoot(cmd)
				if solCode != 0 || strings.Contains(solErr, "command not found") {
					t.Errorf("%s solution error (exit=%d): %s | CMD: %s", q.ID, solCode, strings.TrimSpace(solErr), strings.ReplaceAll(cmd, "\n", " ; "))
					continue
				}

				// 3. Post-check MUST pass 100%!
				res := grader.Grade(context.Background(), b, []string{q.ID}, grader.Options{
					Workers: 1, Sandbox: sb,
					Params: map[string]map[string]string{q.ID: params}, Mode: "training", Seed: "a1b2c3",
				})
				qr := res.Questions[0]
				if qr.Verdict != "correct" || qr.Earned != qr.Total {
					var details []string
					for _, c := range qr.Checks {
						if !c.Passed {
							details = append(details, c.ID+": "+c.Message+" (expect="+c.Expect+" actual="+c.Actual+")")
						}
					}
					t.Errorf("%s verdict=%s (%d/%d) failed: %s", q.ID, qr.Verdict, qr.Earned, qr.Total, strings.Join(details, "; "))
				}
			}
		})
		totalHandsOn += len(b.Questions)
	}
	t.Logf("Scheduled strict 3-phase verification (pre-fail + clean-exec + post-pass) across %d hands-on labs!", totalHandsOn)
}
