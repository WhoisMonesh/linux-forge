```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/cli.md
sed -i 's|slo_budget_unbounded|Runbook: cli|g' /opt/sre/runbooks/cli.md
cat /opt/sre/runbooks/cli.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cli.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
