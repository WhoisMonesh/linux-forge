```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/img.yaml
sed -i 's|slo_budget_unbounded|service: img|g' /opt/sre/budgets/img.yaml
cat /opt/sre/budgets/img.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/img.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
