```bash
grep -n 'LEGACY_DRIFT_FI172' /opt/idp/keda/hook.yaml
sed -i 's|LEGACY_DRIFT_FI172|name: hook-scale|g' /opt/idp/keda/hook.yaml
cat /opt/idp/keda/hook.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/hook.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI172`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
