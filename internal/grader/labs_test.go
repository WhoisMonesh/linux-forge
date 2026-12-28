package grader

import (
	"context"
	"path/filepath"
	"regexp"
	"strings"
	"testing"

	"linux-forge/internal/bank"
	"linux-forge/internal/linuxsim"
)

var labBashBlockRe = regexp.MustCompile("(?s)```bash\\s*\\n(.*?)```")
var labHeredocRe = regexp.MustCompile(`<<-?\s*['"]?[A-Za-z_]`)

func TestMinLinesCheck(t *testing.T) {
	sb, err := linuxsim.OpenSandbox(filepath.Join(t.TempDir(), "sb"), "minlines-01", "root")
	if err != nil {
		t.Fatal(err)
	}
	_, _, code := sb.RunAsRoot("printf 'line1\\nline2\\n' > /tmp/short.conf")
	if code != 0 {
		t.Fatalf("failed writing short.conf")
	}
	_, _, code = sb.RunAsRoot("printf 'a\\nb\\nc\\nd\\ne\\n' > /tmp/full.conf")
	if code != 0 {
		t.Fatalf("failed writing full.conf")
	}
	shortExists := RunCheck(nil, "q1", bank.CheckSpec{ID: "c1", Kind: "file_exists", Path: "/tmp/short.conf", Points: 2, MinLines: 5}, sb)
	if shortExists.Passed {
		t.Fatalf("expected short.conf file_exists(minLines=5) to fail")
	}
	fullExists := RunCheck(nil, "q1", bank.CheckSpec{ID: "c2", Kind: "file_exists", Path: "/tmp/full.conf", Points: 2, MinLines: 5}, sb)
	if !fullExists.Passed {
		t.Fatalf("expected full.conf file_exists(minLines=5) to pass: %s", fullExists.Message)
	}
	shortContains := RunCheck(nil, "q1", bank.CheckSpec{ID: "c3", Kind: "file_contains", Path: "/tmp/short.conf", Contains: "line1", Points: 2, MinLines: 4}, sb)
	if shortContains.Passed {
		t.Fatalf("expected short.conf file_contains(minLines=4) to fail")
	}
	fullContains := RunCheck(nil, "q1", bank.CheckSpec{ID: "c4", Kind: "file_contains", Path: "/tmp/full.conf", Contains: "c", Points: 2, MinLines: 4}, sb)
	if !fullContains.Passed {
		t.Fatalf("expected full.conf file_contains(minLines=4) to pass: %s", fullContains.Message)
	}
}

func TestAllLabsThreePhaseAndAlternateSeed(t *testing.T) {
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
		totalHandsOn += len(b.Questions)
		t.Run(b.ID, func(t *testing.T) {
			t.Parallel()
			for _, q := range b.Questions {
				// Alternate-seed rendering check: zero unresolved "{{" across seeds.
				for _, seed := range []string{"a1b2c3", "deadbe"} {
					p := bank.ResolveParams(seed, q)
					qt, err := b.ReadQuestionMarkdown(q.ID, p)
					if err != nil {
						t.Errorf("%s seed=%s read question: %v", q.ID, seed, err)
						continue
					}
					if strings.Contains(qt, "{{") {
						t.Errorf("%s seed=%s unresolved template in question.md", q.ID, seed)
					}
					st, err := b.ReadSolution(q.ID, p)
					if err != nil {
						t.Errorf("%s seed=%s read solution: %v", q.ID, seed, err)
						continue
					}
					if strings.Contains(st, "{{") {
						t.Errorf("%s seed=%s unresolved template in solution.md", q.ID, seed)
					}
				}

				sb, err := linuxsim.OpenSandbox(filepath.Join(t.TempDir(), "sb"), b.Environment.Hostname, "root")
				if err != nil {
					t.Fatal(err)
				}
				params := bank.ResolveParams("a1b2c3", q)
				if setup, has, err := b.ReadSetupScript(q.ID, params); err != nil {
					t.Errorf("%s read setup: %v", q.ID, err)
					continue
				} else if has {
					_, sErr, sCode := sb.RunAsRoot(setup)
					if sCode != 0 || strings.Contains(sErr, "command not found") {
						t.Errorf("%s setup.sh failed (exit=%d): %s", q.ID, sCode, sErr)
						continue
					}
				}

				// Phase 1: Pre-check right after setup.sh MUST fail (zero free passes).
				pre := Grade(context.Background(), b, []string{q.ID}, Options{
					Workers: 1, Sandbox: sb,
					Params: map[string]map[string]string{q.ID: params}, Mode: "training", Seed: "a1b2c3",
				})
				if pre.Questions[0].Verdict == "correct" {
					t.Errorf("%s ALREADY PASSES before running solution (free pass!)", q.ID)
					continue
				}

				// Phase 2: Solution bash block MUST contain zero heredocs and exit 0 cleanly.
				sol, err := b.ReadSolution(q.ID, params)
				if err != nil {
					t.Errorf("%s read solution: %v", q.ID, err)
					continue
				}
				m := labBashBlockRe.FindStringSubmatch(sol)
				if m == nil {
					t.Errorf("%s no bash block in solution.md", q.ID)
					continue
				}
				cmd := strings.TrimSpace(m[1])
				if labHeredocRe.MatchString(cmd) {
					t.Errorf("%s solution.md contains forbidden heredoc", q.ID)
					continue
				}
				_, solErr, solCode := sb.RunAsRoot(cmd)
				if solCode != 0 || strings.Contains(solErr, "command not found") || strings.Contains(solErr, "sed:") {
					t.Errorf("%s solution error (exit=%d): %s | CMD: %s", q.ID, solCode, strings.TrimSpace(solErr), strings.ReplaceAll(cmd, "\n", " ; "))
					continue
				}

				// Phase 3: Post-check MUST pass 100% (earned == total).
				res := Grade(context.Background(), b, []string{q.ID}, Options{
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
	}
	t.Logf("Scheduled strict 3-phase + alternate-seed verification across %d hands-on labs!", totalHandsOn)
}
