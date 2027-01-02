```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/batch.yaml
sed -i 's|slo_budget_unbounded|service: batch|g' /opt/sre/budgets/batch.yaml
cat /opt/sre/budgets/batch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/batch.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
