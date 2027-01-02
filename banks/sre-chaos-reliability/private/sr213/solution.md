```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/data.md
sed -i 's|slo_budget_unbounded|Runbook: data|g' /opt/sre/runbooks/data.md
cat /opt/sre/runbooks/data.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/data.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
