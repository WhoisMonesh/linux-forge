```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/app.yaml
sed -i 's|slo_budget_unbounded|service: app|g' /opt/sre/budgets/app.yaml
cat /opt/sre/budgets/app.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/app.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
