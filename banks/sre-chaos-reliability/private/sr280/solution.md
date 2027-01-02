```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/etl.md
sed -i 's|slo_budget_unbounded|Game Day: etl|g' /opt/sre/gameday/etl.md
cat /opt/sre/gameday/etl.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/etl.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
