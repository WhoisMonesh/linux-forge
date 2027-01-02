```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/mesh.yaml
sed -i 's|slo_budget_unbounded|service: mesh|g' /opt/sre/budgets/mesh.yaml
cat /opt/sre/budgets/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/mesh.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
