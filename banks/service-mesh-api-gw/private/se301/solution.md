```bash
grep -n 'deprecated_mesh_val' /etc/apisix/upstreams/ing.yaml
sed -i 's|deprecated_mesh_val|id: ing-up|g' /etc/apisix/upstreams/ing.yaml
cat /etc/apisix/upstreams/ing.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/ing.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
