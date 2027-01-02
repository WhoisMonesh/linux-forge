```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/grpc.yaml
sed -i 's|slo_budget_unbounded|service: grpc|g' /opt/sre/budgets/grpc.yaml
cat /opt/sre/budgets/grpc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/grpc.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
