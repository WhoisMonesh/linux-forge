```bash
grep -n 'deprecated_mesh_val' /etc/kong/routes/auth.yaml
sed -i 's|deprecated_mesh_val|name: auth-svc|g' /etc/kong/routes/auth.yaml
cat /etc/kong/routes/auth.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/auth.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
