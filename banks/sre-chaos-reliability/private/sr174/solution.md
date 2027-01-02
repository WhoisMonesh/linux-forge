```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/iam.yaml
sed -i 's|slo_budget_unbounded|service: iam|g' /opt/sre/budgets/iam.yaml
cat /opt/sre/budgets/iam.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/iam.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
