```bash
grep -n 'LEGACY_DRIFT_FI165' /opt/idp/keda/fw.yaml
sed -i 's|LEGACY_DRIFT_FI165|name: fw-scale|g' /opt/idp/keda/fw.yaml
cat /opt/idp/keda/fw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/fw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI165`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
