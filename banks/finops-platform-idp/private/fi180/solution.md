```bash
grep -n 'LEGACY_DRIFT_FI180' /opt/idp/keda/key.yaml
sed -i 's|LEGACY_DRIFT_FI180|name: key-scale|g' /opt/idp/keda/key.yaml
cat /opt/idp/keda/key.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/key.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI180`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
