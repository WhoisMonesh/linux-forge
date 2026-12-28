```bash
grep -n 'LEGACY_DRIFT_SE095' /opt/mesh/mtls/pa-evt.yaml
sed -i 's|LEGACY_DRIFT_SE095|name: evt-strict|g' /opt/mesh/mtls/pa-evt.yaml
cat /opt/mesh/mtls/pa-evt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-evt.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE095`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
