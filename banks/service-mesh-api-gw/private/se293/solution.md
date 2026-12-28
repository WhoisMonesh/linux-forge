```bash
grep -n 'LEGACY_DRIFT_SE293' /etc/apisix/upstreams/grpc.yaml
sed -i 's|LEGACY_DRIFT_SE293|id: grpc-up|g' /etc/apisix/upstreams/grpc.yaml
cat /etc/apisix/upstreams/grpc.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/grpc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE293`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
