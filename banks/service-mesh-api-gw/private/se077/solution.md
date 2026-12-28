```bash
grep -n 'LEGACY_DRIFT_SE077' /opt/mesh/mtls/pa-cache.yaml
sed -i 's|LEGACY_DRIFT_SE077|name: cache-strict|g' /opt/mesh/mtls/pa-cache.yaml
cat /opt/mesh/mtls/pa-cache.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-cache.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
