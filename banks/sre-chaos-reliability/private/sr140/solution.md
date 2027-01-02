```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/calc.yaml
sed -i 's|slo_budget_unbounded|service: calc|g' /opt/sre/budgets/calc.yaml
cat /opt/sre/budgets/calc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/calc.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
