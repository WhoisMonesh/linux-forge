```bash
grep -n 'LEGACY_DRIFT_FI127' /opt/idp/keda/alert.yaml
sed -i 's|LEGACY_DRIFT_FI127|name: alert-scale|g' /opt/idp/keda/alert.yaml
cat /opt/idp/keda/alert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/alert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI127`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
