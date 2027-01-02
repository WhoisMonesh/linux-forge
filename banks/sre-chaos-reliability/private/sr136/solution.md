```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/blob.yaml
sed -i 's|slo_budget_unbounded|service: blob|g' /opt/sre/budgets/blob.yaml
cat /opt/sre/budgets/blob.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/blob.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
