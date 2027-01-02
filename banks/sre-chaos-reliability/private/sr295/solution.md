```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/ha.md
sed -i 's|slo_budget_unbounded|Game Day: ha|g' /opt/sre/gameday/ha.md
cat /opt/sre/gameday/ha.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/ha.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
