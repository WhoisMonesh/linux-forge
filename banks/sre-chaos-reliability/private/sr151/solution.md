```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/data.yaml
sed -i 's|slo_budget_unbounded|service: data|g' /opt/sre/budgets/data.yaml
cat /opt/sre/budgets/data.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/data.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
