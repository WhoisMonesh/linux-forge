```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/bus.md
sed -i 's|slo_budget_unbounded|Runbook: bus|g' /opt/sre/runbooks/bus.md
cat /opt/sre/runbooks/bus.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/bus.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
