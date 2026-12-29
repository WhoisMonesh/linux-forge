```bash
grep -n 'deprecated_mesh_val' /etc/kong/routes/map.yaml
sed -i 's|deprecated_mesh_val|name: map-svc|g' /etc/kong/routes/map.yaml
cat /etc/kong/routes/map.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/map.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
