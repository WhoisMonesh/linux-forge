```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/meta.yaml
sed -i 's|slo_budget_unbounded|service: meta|g' /opt/sre/budgets/meta.yaml
cat /opt/sre/budgets/meta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/meta.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
