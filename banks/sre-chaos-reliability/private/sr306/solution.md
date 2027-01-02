```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/log.md
sed -i 's|slo_budget_unbounded|Game Day: log|g' /opt/sre/gameday/log.md
cat /opt/sre/gameday/log.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/log.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
