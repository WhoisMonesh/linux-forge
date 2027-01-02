```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/key.md
sed -i 's|slo_budget_unbounded|Game Day: key|g' /opt/sre/gameday/key.md
cat /opt/sre/gameday/key.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/key.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
