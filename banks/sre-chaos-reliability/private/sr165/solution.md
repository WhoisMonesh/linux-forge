```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/fw.yaml
sed -i 's|slo_budget_unbounded|service: fw|g' /opt/sre/budgets/fw.yaml
cat /opt/sre/budgets/fw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/fw.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
