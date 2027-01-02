```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/ci.yaml
sed -i 's|slo_budget_unbounded|service: ci|g' /opt/sre/budgets/ci.yaml
cat /opt/sre/budgets/ci.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/ci.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
