```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/cert.yaml
sed -i 's|slo_budget_unbounded|service: cert|g' /opt/sre/budgets/cert.yaml
cat /opt/sre/budgets/cert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/cert.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
