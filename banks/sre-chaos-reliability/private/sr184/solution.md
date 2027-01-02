```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/map.yaml
sed -i 's|slo_budget_unbounded|service: map|g' /opt/sre/budgets/map.yaml
cat /opt/sre/budgets/map.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/map.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
