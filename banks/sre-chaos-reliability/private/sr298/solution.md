```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/iam.md
sed -i 's|slo_budget_unbounded|Game Day: iam|g' /opt/sre/gameday/iam.md
cat /opt/sre/gameday/iam.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/iam.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
