```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/calc.md
sed -i 's|slo_budget_unbounded|Runbook: calc|g' /opt/sre/runbooks/calc.md
cat /opt/sre/runbooks/calc.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/calc.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
