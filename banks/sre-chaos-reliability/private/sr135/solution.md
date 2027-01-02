```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/bill.yaml
sed -i 's|slo_budget_unbounded|service: bill|g' /opt/sre/budgets/bill.yaml
cat /opt/sre/budgets/bill.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/bill.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
