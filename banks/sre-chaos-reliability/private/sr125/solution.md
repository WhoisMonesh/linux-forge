```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/acct.yaml
sed -i 's|slo_budget_unbounded|service: acct|g' /opt/sre/budgets/acct.yaml
cat /opt/sre/budgets/acct.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/acct.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
