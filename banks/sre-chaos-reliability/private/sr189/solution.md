```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/alert.md
sed -i 's|slo_budget_unbounded|Runbook: alert|g' /opt/sre/runbooks/alert.md
cat /opt/sre/runbooks/alert.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/alert.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
