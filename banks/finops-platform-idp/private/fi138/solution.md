```bash
grep -n 'LEGACY_DRIFT_FI138' /opt/idp/keda/bus.yaml
sed -i 's|LEGACY_DRIFT_FI138|name: bus-scale|g' /opt/idp/keda/bus.yaml
cat /opt/idp/keda/bus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/bus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI138`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
