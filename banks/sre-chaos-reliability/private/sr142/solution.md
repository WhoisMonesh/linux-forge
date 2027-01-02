```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/cdn.yaml
sed -i 's|slo_budget_unbounded|service: cdn|g' /opt/sre/budgets/cdn.yaml
cat /opt/sre/budgets/cdn.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/cdn.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
