```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/log.md
sed -i 's|slo_budget_unbounded|Runbook: log|g' /opt/sre/runbooks/log.md
cat /opt/sre/runbooks/log.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/log.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
