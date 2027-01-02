```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/file.md
sed -i 's|slo_budget_unbounded|Runbook: file|g' /opt/sre/runbooks/file.md
cat /opt/sre/runbooks/file.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/file.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
