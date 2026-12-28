```bash
grep -n 'LEGACY_DRIFT_FI169' /opt/idp/keda/grpc.yaml
sed -i 's|LEGACY_DRIFT_FI169|name: grpc-scale|g' /opt/idp/keda/grpc.yaml
cat /opt/idp/keda/grpc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/grpc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI169`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
