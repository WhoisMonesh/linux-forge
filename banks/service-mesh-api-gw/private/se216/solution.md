```bash
grep -n 'deprecated_mesh_val' /etc/kong/routes/docs.yaml
sed -i 's|deprecated_mesh_val|name: docs-svc|g' /etc/kong/routes/docs.yaml
cat /etc/kong/routes/docs.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/docs.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
