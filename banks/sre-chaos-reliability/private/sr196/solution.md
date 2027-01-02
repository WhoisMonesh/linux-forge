```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/batch.md
sed -i 's|slo_budget_unbounded|Runbook: batch|g' /opt/sre/runbooks/batch.md
cat /opt/sre/runbooks/batch.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/batch.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
