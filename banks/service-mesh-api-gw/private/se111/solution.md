```bash
grep -n 'LEGACY_DRIFT_SE111' /opt/mesh/mtls/pa-hr.yaml
sed -i 's|LEGACY_DRIFT_SE111|name: hr-strict|g' /opt/mesh/mtls/pa-hr.yaml
cat /opt/mesh/mtls/pa-hr.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-hr.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE111`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
