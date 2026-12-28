```bash
grep -n 'LEGACY_DRIFT_SE085' /opt/mesh/mtls/pa-cms.yaml
sed -i 's|LEGACY_DRIFT_SE085|name: cms-strict|g' /opt/mesh/mtls/pa-cms.yaml
cat /opt/mesh/mtls/pa-cms.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-cms.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE085`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
