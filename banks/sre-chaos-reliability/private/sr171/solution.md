```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/ha.yaml
sed -i 's|slo_budget_unbounded|service: ha|g' /opt/sre/budgets/ha.yaml
cat /opt/sre/budgets/ha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/ha.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
