```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/flag.yaml
sed -i 's|slo_budget_unbounded|service: flag|g' /opt/sre/budgets/flag.yaml
cat /opt/sre/budgets/flag.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/flag.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
