```bash
grep -n 'LEGACY_DRIFT_SR169' /opt/sre/budgets/grpc.yaml
sed -i 's|LEGACY_DRIFT_SR169|service: grpc|g' /opt/sre/budgets/grpc.yaml
cat /opt/sre/budgets/grpc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/grpc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR169`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
