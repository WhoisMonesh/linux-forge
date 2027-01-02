```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/core.yaml
sed -i 's|slo_budget_unbounded|service: core|g' /opt/sre/budgets/core.yaml
cat /opt/sre/budgets/core.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/core.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
