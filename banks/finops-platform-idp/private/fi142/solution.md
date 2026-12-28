```bash
grep -n 'LEGACY_DRIFT_FI142' /opt/idp/keda/cdn.yaml
sed -i 's|LEGACY_DRIFT_FI142|name: cdn-scale|g' /opt/idp/keda/cdn.yaml
cat /opt/idp/keda/cdn.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/cdn.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI142`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
