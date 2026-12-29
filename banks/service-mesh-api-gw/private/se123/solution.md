```bash
grep -n 'deprecated_mesh_val' /opt/mesh/mtls/pa-mesh.yaml
sed -i 's|deprecated_mesh_val|name: mesh-strict|g' /opt/mesh/mtls/pa-mesh.yaml
cat /opt/mesh/mtls/pa-mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-mesh.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
