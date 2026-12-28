```bash
grep -n 'LEGACY_DRIFT_FI185' /opt/idp/keda/mesh.yaml
sed -i 's|LEGACY_DRIFT_FI185|name: mesh-scale|g' /opt/idp/keda/mesh.yaml
cat /opt/idp/keda/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/mesh.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI185`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
