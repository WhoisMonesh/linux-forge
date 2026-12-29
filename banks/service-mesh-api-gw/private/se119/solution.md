```bash
grep -n 'deprecated_mesh_val' /opt/mesh/mtls/pa-kiosk.yaml
sed -i 's|deprecated_mesh_val|name: kiosk-strict|g' /opt/mesh/mtls/pa-kiosk.yaml
cat /opt/mesh/mtls/pa-kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-kiosk.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
