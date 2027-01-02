```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/cdn.md
sed -i 's|slo_budget_unbounded|Game Day: cdn|g' /opt/sre/gameday/cdn.md
cat /opt/sre/gameday/cdn.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/cdn.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
