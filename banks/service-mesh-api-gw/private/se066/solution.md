```bash
grep -n 'LEGACY_DRIFT_SE066' /opt/mesh/mtls/pa-api.yaml
sed -i 's|LEGACY_DRIFT_SE066|name: api-strict|g' /opt/mesh/mtls/pa-api.yaml
cat /opt/mesh/mtls/pa-api.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-api.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
