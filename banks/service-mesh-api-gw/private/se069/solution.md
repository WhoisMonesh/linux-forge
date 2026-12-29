```bash
grep -n 'deprecated_mesh_val' /opt/mesh/mtls/pa-auth.yaml
sed -i 's|deprecated_mesh_val|name: auth-strict|g' /opt/mesh/mtls/pa-auth.yaml
cat /opt/mesh/mtls/pa-auth.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-auth.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
