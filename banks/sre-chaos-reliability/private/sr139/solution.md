```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/cache.yaml
sed -i 's|slo_budget_unbounded|service: cache|g' /opt/sre/budgets/cache.yaml
cat /opt/sre/budgets/cache.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/cache.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
