```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/exp.md
sed -i 's|slo_budget_unbounded|Runbook: exp|g' /opt/sre/runbooks/exp.md
cat /opt/sre/runbooks/exp.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/exp.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
