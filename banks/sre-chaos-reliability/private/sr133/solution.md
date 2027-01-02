```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/bak.yaml
sed -i 's|slo_budget_unbounded|service: bak|g' /opt/sre/budgets/bak.yaml
cat /opt/sre/budgets/bak.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/bak.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
