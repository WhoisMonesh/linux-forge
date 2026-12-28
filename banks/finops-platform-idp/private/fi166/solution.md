```bash
grep -n 'LEGACY_DRIFT_FI166' /opt/idp/keda/geo.yaml
sed -i 's|LEGACY_DRIFT_FI166|name: geo-scale|g' /opt/idp/keda/geo.yaml
cat /opt/idp/keda/geo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/geo.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI166`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
