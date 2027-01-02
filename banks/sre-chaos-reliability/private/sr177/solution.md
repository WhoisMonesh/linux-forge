```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/ing.yaml
sed -i 's|slo_budget_unbounded|service: ing|g' /opt/sre/budgets/ing.yaml
cat /opt/sre/budgets/ing.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/ing.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
