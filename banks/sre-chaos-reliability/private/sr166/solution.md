```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/geo.yaml
sed -i 's|slo_budget_unbounded|service: geo|g' /opt/sre/budgets/geo.yaml
cat /opt/sre/budgets/geo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/geo.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
