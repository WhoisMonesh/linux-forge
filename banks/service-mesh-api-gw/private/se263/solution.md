```bash
grep -n 'deprecated_mesh_val' /etc/apisix/upstreams/cache.yaml
sed -i 's|deprecated_mesh_val|id: cache-up|g' /etc/apisix/upstreams/cache.yaml
cat /etc/apisix/upstreams/cache.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/cache.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
