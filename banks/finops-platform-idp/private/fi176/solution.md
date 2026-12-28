```bash
grep -n 'LEGACY_DRIFT_FI176' /opt/idp/keda/img.yaml
sed -i 's|LEGACY_DRIFT_FI176|name: img-scale|g' /opt/idp/keda/img.yaml
cat /opt/idp/keda/img.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/img.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI176`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
