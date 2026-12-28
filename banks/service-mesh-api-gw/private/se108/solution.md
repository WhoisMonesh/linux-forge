```bash
grep -n 'LEGACY_DRIFT_SE108' /opt/mesh/mtls/pa-gw.yaml
sed -i 's|LEGACY_DRIFT_SE108|name: gw-strict|g' /opt/mesh/mtls/pa-gw.yaml
cat /opt/mesh/mtls/pa-gw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-gw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE108`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
