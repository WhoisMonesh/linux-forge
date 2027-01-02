```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/evt.md
sed -i 's|slo_budget_unbounded|Runbook: evt|g' /opt/sre/runbooks/evt.md
cat /opt/sre/runbooks/evt.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/evt.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
