```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/flow.yaml
sed -i 's|slo_budget_unbounded|service: flow|g' /opt/sre/budgets/flow.yaml
cat /opt/sre/budgets/flow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/flow.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
