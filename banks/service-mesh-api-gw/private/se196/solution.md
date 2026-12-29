```bash
grep -n 'deprecated_mesh_val' /etc/kong/routes/batch.yaml
sed -i 's|deprecated_mesh_val|name: batch-svc|g' /etc/kong/routes/batch.yaml
cat /etc/kong/routes/batch.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/batch.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
