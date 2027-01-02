```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/core.md
sed -i 's|slo_budget_unbounded|Game Day: core|g' /opt/sre/gameday/core.md
cat /opt/sre/gameday/core.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/core.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
