```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/auth.yaml
sed -i 's|slo_budget_unbounded|service: auth|g' /opt/sre/budgets/auth.yaml
cat /opt/sre/budgets/auth.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/auth.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
