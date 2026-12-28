```bash
grep -n 'LEGACY_DRIFT_FI183' /opt/idp/keda/mail.yaml
sed -i 's|LEGACY_DRIFT_FI183|name: mail-scale|g' /opt/idp/keda/mail.yaml
cat /opt/idp/keda/mail.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/mail.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI183`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
