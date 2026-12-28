```bash
grep -n 'LEGACY_DRIFT_FI129' /opt/idp/keda/app.yaml
sed -i 's|LEGACY_DRIFT_FI129|name: app-scale|g' /opt/idp/keda/app.yaml
cat /opt/idp/keda/app.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/app.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI129`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
