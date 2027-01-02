```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/db.yaml
sed -i 's|slo_budget_unbounded|service: db|g' /opt/sre/budgets/db.yaml
cat /opt/sre/budgets/db.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/db.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
