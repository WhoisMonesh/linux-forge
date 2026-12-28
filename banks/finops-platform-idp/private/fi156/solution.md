```bash
grep -n 'LEGACY_DRIFT_FI156' /opt/idp/keda/etl.yaml
sed -i 's|LEGACY_DRIFT_FI156|name: etl-scale|g' /opt/idp/keda/etl.yaml
cat /opt/idp/keda/etl.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/etl.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI156`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
