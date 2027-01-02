```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/inv.yaml
sed -i 's|slo_budget_unbounded|service: inv|g' /opt/sre/budgets/inv.yaml
cat /opt/sre/budgets/inv.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/inv.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
