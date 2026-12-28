```bash
grep -n 'LEGACY_DRIFT_FI181' /opt/idp/keda/kiosk.yaml
sed -i 's|LEGACY_DRIFT_FI181|name: kiosk-scale|g' /opt/idp/keda/kiosk.yaml
cat /opt/idp/keda/kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/kiosk.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI181`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
