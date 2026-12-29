```bash
grep -n 'deprecated_mesh_val' /etc/kong/routes/hook.yaml
sed -i 's|deprecated_mesh_val|name: hook-svc|g' /etc/kong/routes/hook.yaml
cat /etc/kong/routes/hook.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/hook.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
