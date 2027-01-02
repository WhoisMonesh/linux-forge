```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/gql.md
sed -i 's|slo_budget_unbounded|Game Day: gql|g' /opt/sre/gameday/gql.md
cat /opt/sre/gameday/gql.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/gql.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
