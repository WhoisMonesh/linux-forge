```bash
grep -n 'deprecated_mesh_val' /etc/kong/routes/iam.yaml
sed -i 's|deprecated_mesh_val|name: iam-svc|g' /etc/kong/routes/iam.yaml
cat /etc/kong/routes/iam.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/iam.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
