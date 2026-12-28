```bash
grep -n 'LEGACY_DRIFT_SE083' /opt/mesh/mtls/pa-ci.yaml
sed -i 's|LEGACY_DRIFT_SE083|name: ci-strict|g' /opt/mesh/mtls/pa-ci.yaml
cat /opt/mesh/mtls/pa-ci.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-ci.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE083`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
