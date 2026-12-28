```bash
grep -n 'LEGACY_DRIFT_SE104' /opt/mesh/mtls/pa-geo.yaml
sed -i 's|LEGACY_DRIFT_SE104|name: geo-strict|g' /opt/mesh/mtls/pa-geo.yaml
cat /opt/mesh/mtls/pa-geo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-geo.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE104`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
