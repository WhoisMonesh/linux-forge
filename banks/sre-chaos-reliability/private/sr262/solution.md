```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/bus.md
sed -i 's|slo_budget_unbounded|Game Day: bus|g' /opt/sre/gameday/bus.md
cat /opt/sre/gameday/bus.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/bus.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
