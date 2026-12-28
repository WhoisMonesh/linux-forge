```bash
grep -n 'LEGACY_DRIFT_IA115' /etc/krb5.conf.d/ing.conf
sed -i 's|LEGACY_DRIFT_IA115|ING.INTERNAL|g' /etc/krb5.conf.d/ing.conf
cat /etc/krb5.conf.d/ing.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/ing.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA115`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
