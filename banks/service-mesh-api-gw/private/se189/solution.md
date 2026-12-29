```bash
grep -n 'deprecated_mesh_val' /etc/kong/routes/alert.yaml
sed -i 's|deprecated_mesh_val|name: alert-svc|g' /etc/kong/routes/alert.yaml
cat /etc/kong/routes/alert.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/alert.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
