```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/fin.md
sed -i 's|slo_budget_unbounded|Runbook: fin|g' /opt/sre/runbooks/fin.md
cat /opt/sre/runbooks/fin.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/fin.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
