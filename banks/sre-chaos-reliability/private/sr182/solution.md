```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/log.yaml
sed -i 's|slo_budget_unbounded|service: log|g' /opt/sre/budgets/log.yaml
cat /opt/sre/budgets/log.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/log.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
