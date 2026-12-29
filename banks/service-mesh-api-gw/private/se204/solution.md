```bash
grep -n 'deprecated_mesh_val' /etc/kong/routes/cdn.yaml
sed -i 's|deprecated_mesh_val|name: cdn-svc|g' /etc/kong/routes/cdn.yaml
cat /etc/kong/routes/cdn.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/cdn.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
