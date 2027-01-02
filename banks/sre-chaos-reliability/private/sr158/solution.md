```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/exp.yaml
sed -i 's|slo_budget_unbounded|service: exp|g' /opt/sre/budgets/exp.yaml
cat /opt/sre/budgets/exp.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/exp.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
