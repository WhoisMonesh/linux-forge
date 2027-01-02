```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/fin.yaml
sed -i 's|slo_budget_unbounded|service: fin|g' /opt/sre/budgets/fin.yaml
cat /opt/sre/budgets/fin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/fin.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
