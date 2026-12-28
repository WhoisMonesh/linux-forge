```bash
grep -n 'LEGACY_DRIFT_IA067' /etc/krb5.conf.d/app.conf
sed -i 's|LEGACY_DRIFT_IA067|APP.INTERNAL|g' /etc/krb5.conf.d/app.conf
cat /etc/krb5.conf.d/app.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/app.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA067`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
