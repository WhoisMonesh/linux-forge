```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/file.yaml
sed -i 's|slo_budget_unbounded|service: file|g' /opt/sre/budgets/file.yaml
cat /opt/sre/budgets/file.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/file.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
