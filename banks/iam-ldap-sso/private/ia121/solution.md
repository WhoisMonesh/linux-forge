```bash
grep -n 'LEGACY_DRIFT_IA121' /etc/krb5.conf.d/mail.conf
sed -i 's|LEGACY_DRIFT_IA121|MAIL.INTERNAL|g' /etc/krb5.conf.d/mail.conf
cat /etc/krb5.conf.d/mail.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/mail.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA121`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
