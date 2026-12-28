```bash
grep -n 'LEGACY_DRIFT_FI307' /opt/idp/finops/mail.yaml
sed -i 's|LEGACY_DRIFT_FI307|team: mail|g' /opt/idp/finops/mail.yaml
cat /opt/idp/finops/mail.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/mail.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI307`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
