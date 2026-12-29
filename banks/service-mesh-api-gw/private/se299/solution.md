```bash
grep -n 'deprecated_mesh_val' /etc/apisix/upstreams/idx.yaml
sed -i 's|deprecated_mesh_val|id: idx-up|g' /etc/apisix/upstreams/idx.yaml
cat /etc/apisix/upstreams/idx.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/idx.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
