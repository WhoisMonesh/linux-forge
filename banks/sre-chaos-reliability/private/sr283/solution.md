```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/fed.md
sed -i 's|slo_budget_unbounded|Game Day: fed|g' /opt/sre/gameday/fed.md
cat /opt/sre/gameday/fed.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/fed.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
