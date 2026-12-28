```bash
grep -n 'LEGACY_DRIFT_FI136' /opt/idp/keda/blob.yaml
sed -i 's|LEGACY_DRIFT_FI136|name: blob-scale|g' /opt/idp/keda/blob.yaml
cat /opt/idp/keda/blob.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/blob.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI136`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
