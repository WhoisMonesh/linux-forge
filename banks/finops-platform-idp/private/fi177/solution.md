```bash
grep -n 'LEGACY_DRIFT_FI177' /opt/idp/keda/ing.yaml
sed -i 's|LEGACY_DRIFT_FI177|name: ing-scale|g' /opt/idp/keda/ing.yaml
cat /opt/idp/keda/ing.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/ing.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI177`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
