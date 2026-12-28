```bash
grep -n 'LEGACY_DRIFT_FI128' /opt/idp/keda/api.yaml
sed -i 's|LEGACY_DRIFT_FI128|name: api-scale|g' /opt/idp/keda/api.yaml
cat /opt/idp/keda/api.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/api.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI128`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
