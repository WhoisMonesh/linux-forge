```bash
grep -n 'LEGACY_DRIFT_FI170' /opt/idp/keda/gw.yaml
sed -i 's|LEGACY_DRIFT_FI170|name: gw-scale|g' /opt/idp/keda/gw.yaml
cat /opt/idp/keda/gw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/gw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI170`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
