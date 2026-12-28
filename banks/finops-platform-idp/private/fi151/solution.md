```bash
grep -n 'LEGACY_DRIFT_FI151' /opt/idp/keda/data.yaml
sed -i 's|LEGACY_DRIFT_FI151|name: data-scale|g' /opt/idp/keda/data.yaml
cat /opt/idp/keda/data.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/data.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI151`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
