```bash
grep -n 'LEGACY_DRIFT_SE309' /etc/apisix/upstreams/mesh.yaml
sed -i 's|LEGACY_DRIFT_SE309|id: mesh-up|g' /etc/apisix/upstreams/mesh.yaml
cat /etc/apisix/upstreams/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/mesh.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE309`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
