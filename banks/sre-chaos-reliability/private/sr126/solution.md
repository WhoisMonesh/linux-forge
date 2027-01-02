```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/adm.yaml
sed -i 's|slo_budget_unbounded|service: adm|g' /opt/sre/budgets/adm.yaml
cat /opt/sre/budgets/adm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/adm.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
