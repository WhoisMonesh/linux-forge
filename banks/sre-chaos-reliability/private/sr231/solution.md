```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/grpc.md
sed -i 's|slo_budget_unbounded|Runbook: grpc|g' /opt/sre/runbooks/grpc.md
cat /opt/sre/runbooks/grpc.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/grpc.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
