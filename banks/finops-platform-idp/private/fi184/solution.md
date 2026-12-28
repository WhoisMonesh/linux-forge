```bash
grep -n 'LEGACY_DRIFT_FI184' /opt/idp/keda/map.yaml
sed -i 's|LEGACY_DRIFT_FI184|name: map-scale|g' /opt/idp/keda/map.yaml
cat /opt/idp/keda/map.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/map.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI184`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
