```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/auto.md
sed -i 's|slo_budget_unbounded|Runbook: auto|g' /opt/sre/runbooks/auto.md
cat /opt/sre/runbooks/auto.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/auto.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
