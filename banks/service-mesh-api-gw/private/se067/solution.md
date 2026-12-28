```bash
grep -n 'LEGACY_DRIFT_SE067' /opt/mesh/mtls/pa-app.yaml
sed -i 's|LEGACY_DRIFT_SE067|name: app-strict|g' /opt/mesh/mtls/pa-app.yaml
cat /opt/mesh/mtls/pa-app.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-app.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE067`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
