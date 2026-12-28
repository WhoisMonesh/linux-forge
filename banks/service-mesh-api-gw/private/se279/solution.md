```bash
grep -n 'LEGACY_DRIFT_SE279' /etc/apisix/upstreams/edge.yaml
sed -i 's|LEGACY_DRIFT_SE279|id: edge-up|g' /etc/apisix/upstreams/edge.yaml
cat /etc/apisix/upstreams/edge.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/edge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE279`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
