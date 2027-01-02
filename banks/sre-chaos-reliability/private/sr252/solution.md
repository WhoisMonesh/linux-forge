```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/api.md
sed -i 's|slo_budget_unbounded|Game Day: api|g' /opt/sre/gameday/api.md
cat /opt/sre/gameday/api.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/api.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
