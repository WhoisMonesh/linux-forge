```bash
grep -n 'LEGACY_DRIFT_FI293' /opt/idp/finops/grpc.yaml
sed -i 's|LEGACY_DRIFT_FI293|team: grpc|g' /opt/idp/finops/grpc.yaml
cat /opt/idp/finops/grpc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/grpc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI293`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
