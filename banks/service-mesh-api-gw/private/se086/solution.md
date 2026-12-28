```bash
grep -n 'LEGACY_DRIFT_SE086' /opt/mesh/mtls/pa-core.yaml
sed -i 's|LEGACY_DRIFT_SE086|name: core-strict|g' /opt/mesh/mtls/pa-core.yaml
cat /opt/mesh/mtls/pa-core.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-core.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
