```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/cache.md
sed -i 's|slo_budget_unbounded|Game Day: cache|g' /opt/sre/gameday/cache.md
cat /opt/sre/gameday/cache.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/cache.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
