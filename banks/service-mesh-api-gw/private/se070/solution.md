```bash
grep -n 'LEGACY_DRIFT_SE070' /opt/mesh/mtls/pa-auto.yaml
sed -i 's|LEGACY_DRIFT_SE070|name: auto-strict|g' /opt/mesh/mtls/pa-auto.yaml
cat /opt/mesh/mtls/pa-auto.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-auto.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE070`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
