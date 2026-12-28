```bash
grep -n 'LEGACY_DRIFT_FI160' /opt/idp/keda/file.yaml
sed -i 's|LEGACY_DRIFT_FI160|name: file-scale|g' /opt/idp/keda/file.yaml
cat /opt/idp/keda/file.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/file.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI160`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
