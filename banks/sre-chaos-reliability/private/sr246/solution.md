```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/map.md
sed -i 's|slo_budget_unbounded|Runbook: map|g' /opt/sre/runbooks/map.md
cat /opt/sre/runbooks/map.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/map.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
