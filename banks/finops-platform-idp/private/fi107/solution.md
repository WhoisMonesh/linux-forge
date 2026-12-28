```bash
grep -n 'LEGACY_DRIFT_FI107' /opt/idp/crossplane/grpc.yaml
sed -i 's|LEGACY_DRIFT_FI107|name: grpc-db|g' /opt/idp/crossplane/grpc.yaml
cat /opt/idp/crossplane/grpc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/grpc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI107`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
