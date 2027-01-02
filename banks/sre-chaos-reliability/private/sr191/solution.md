```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/app.md
sed -i 's|slo_budget_unbounded|Runbook: app|g' /opt/sre/runbooks/app.md
cat /opt/sre/runbooks/app.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/app.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
