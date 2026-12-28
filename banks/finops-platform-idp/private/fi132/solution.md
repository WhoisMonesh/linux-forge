```bash
grep -n 'LEGACY_DRIFT_FI132' /opt/idp/keda/auto.yaml
sed -i 's|LEGACY_DRIFT_FI132|name: auto-scale|g' /opt/idp/keda/auto.yaml
cat /opt/idp/keda/auto.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/auto.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI132`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
