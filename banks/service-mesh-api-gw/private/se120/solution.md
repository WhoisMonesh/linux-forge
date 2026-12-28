```bash
grep -n 'LEGACY_DRIFT_SE120' /opt/mesh/mtls/pa-log.yaml
sed -i 's|LEGACY_DRIFT_SE120|name: log-strict|g' /opt/mesh/mtls/pa-log.yaml
cat /opt/mesh/mtls/pa-log.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-log.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE120`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
