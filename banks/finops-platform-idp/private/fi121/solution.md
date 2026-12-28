```bash
grep -n 'LEGACY_DRIFT_FI121' /opt/idp/crossplane/mail.yaml
sed -i 's|LEGACY_DRIFT_FI121|name: mail-db|g' /opt/idp/crossplane/mail.yaml
cat /opt/idp/crossplane/mail.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/mail.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI121`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
