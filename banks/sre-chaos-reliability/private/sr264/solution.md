```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/calc.md
sed -i 's|slo_budget_unbounded|Game Day: calc|g' /opt/sre/gameday/calc.md
cat /opt/sre/gameday/calc.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/calc.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
