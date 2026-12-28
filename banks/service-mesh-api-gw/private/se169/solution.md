```bash
grep -n 'LEGACY_DRIFT_SE169' /etc/envoy/clusters/grpc.yaml
sed -i 's|LEGACY_DRIFT_SE169|name: grpc_cluster|g' /etc/envoy/clusters/grpc.yaml
cat /etc/envoy/clusters/grpc.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/grpc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE169`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
