```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/boot.yaml
sed -i 's|slo_budget_unbounded|service: boot|g' /opt/sre/budgets/boot.yaml
cat /opt/sre/budgets/boot.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/boot.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
