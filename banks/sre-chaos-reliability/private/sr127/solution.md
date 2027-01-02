```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/alert.yaml
sed -i 's|slo_budget_unbounded|service: alert|g' /opt/sre/budgets/alert.yaml
cat /opt/sre/budgets/alert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/alert.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
