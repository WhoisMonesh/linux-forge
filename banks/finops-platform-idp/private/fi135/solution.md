```bash
grep -n 'LEGACY_DRIFT_FI135' /opt/idp/keda/bill.yaml
sed -i 's|LEGACY_DRIFT_FI135|name: bill-scale|g' /opt/idp/keda/bill.yaml
cat /opt/idp/keda/bill.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/bill.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI135`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
