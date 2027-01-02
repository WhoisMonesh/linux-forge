```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/core.md
sed -i 's|slo_budget_unbounded|Runbook: core|g' /opt/sre/runbooks/core.md
cat /opt/sre/runbooks/core.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/core.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
