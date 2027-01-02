```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/crm.md
sed -i 's|slo_budget_unbounded|Game Day: crm|g' /opt/sre/gameday/crm.md
cat /opt/sre/gameday/crm.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/crm.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
