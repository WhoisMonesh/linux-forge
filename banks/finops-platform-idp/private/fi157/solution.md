```bash
grep -n 'LEGACY_DRIFT_FI157' /opt/idp/keda/evt.yaml
sed -i 's|LEGACY_DRIFT_FI157|name: evt-scale|g' /opt/idp/keda/evt.yaml
cat /opt/idp/keda/evt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/evt.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI157`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
