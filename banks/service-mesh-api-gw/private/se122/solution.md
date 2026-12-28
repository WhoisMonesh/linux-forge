```bash
grep -n 'LEGACY_DRIFT_SE122' /opt/mesh/mtls/pa-map.yaml
sed -i 's|LEGACY_DRIFT_SE122|name: map-strict|g' /opt/mesh/mtls/pa-map.yaml
cat /opt/mesh/mtls/pa-map.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-map.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE122`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
