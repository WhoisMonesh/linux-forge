```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/bak.md
sed -i 's|slo_budget_unbounded|Runbook: bak|g' /opt/sre/runbooks/bak.md
cat /opt/sre/runbooks/bak.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/bak.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
