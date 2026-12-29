```bash
grep -n 'deprecated_mesh_val' /etc/apisix/upstreams/api.yaml
sed -i 's|deprecated_mesh_val|id: api-up|g' /etc/apisix/upstreams/api.yaml
cat /etc/apisix/upstreams/api.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/api.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
