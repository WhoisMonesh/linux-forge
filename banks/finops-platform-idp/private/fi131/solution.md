```bash
grep -n 'LEGACY_DRIFT_FI131' /opt/idp/keda/auth.yaml
sed -i 's|LEGACY_DRIFT_FI131|name: auth-scale|g' /opt/idp/keda/auth.yaml
cat /opt/idp/keda/auth.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/auth.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI131`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
