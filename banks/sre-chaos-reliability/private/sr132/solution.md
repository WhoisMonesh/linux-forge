```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/auto.yaml
sed -i 's|slo_budget_unbounded|service: auto|g' /opt/sre/budgets/auto.yaml
cat /opt/sre/budgets/auto.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/auto.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
