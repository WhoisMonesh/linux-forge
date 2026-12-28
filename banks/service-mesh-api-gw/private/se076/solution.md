```bash
grep -n 'LEGACY_DRIFT_SE076' /opt/mesh/mtls/pa-bus.yaml
sed -i 's|LEGACY_DRIFT_SE076|name: bus-strict|g' /opt/mesh/mtls/pa-bus.yaml
cat /opt/mesh/mtls/pa-bus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-bus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE076`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
