```bash
grep -n 'LEGACY_DRIFT_FI159' /opt/idp/keda/fed.yaml
sed -i 's|LEGACY_DRIFT_FI159|name: fed-scale|g' /opt/idp/keda/fed.yaml
cat /opt/idp/keda/fed.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/fed.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI159`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
