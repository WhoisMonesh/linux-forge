```bash
grep -n 'LEGACY_DRIFT_SE231' /etc/kong/routes/grpc.yaml
sed -i 's|LEGACY_DRIFT_SE231|name: grpc-svc|g' /etc/kong/routes/grpc.yaml
cat /etc/kong/routes/grpc.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/grpc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE231`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
