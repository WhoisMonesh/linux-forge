```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/edge.yaml
sed -i 's|slo_budget_unbounded|service: edge|g' /opt/sre/budgets/edge.yaml
cat /opt/sre/budgets/edge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/edge.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
