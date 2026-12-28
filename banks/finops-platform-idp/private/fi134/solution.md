```bash
grep -n 'LEGACY_DRIFT_FI134' /opt/idp/keda/batch.yaml
sed -i 's|LEGACY_DRIFT_FI134|name: batch-scale|g' /opt/idp/keda/batch.yaml
cat /opt/idp/keda/batch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/batch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI134`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
