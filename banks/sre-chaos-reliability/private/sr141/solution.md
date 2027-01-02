```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/cart.yaml
sed -i 's|slo_budget_unbounded|service: cart|g' /opt/sre/budgets/cart.yaml
cat /opt/sre/budgets/cart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/cart.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
