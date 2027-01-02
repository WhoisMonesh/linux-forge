```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/idx.md
sed -i 's|slo_budget_unbounded|Runbook: idx|g' /opt/sre/runbooks/idx.md
cat /opt/sre/runbooks/idx.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/idx.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
