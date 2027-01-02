```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/api.yaml
sed -i 's|slo_budget_unbounded|service: api|g' /opt/sre/budgets/api.yaml
cat /opt/sre/budgets/api.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/api.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
