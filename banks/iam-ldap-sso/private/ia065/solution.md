```bash
grep -n 'LEGACY_DRIFT_IA065' /etc/krb5.conf.d/alert.conf
sed -i 's|LEGACY_DRIFT_IA065|ALERT.INTERNAL|g' /etc/krb5.conf.d/alert.conf
cat /etc/krb5.conf.d/alert.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/alert.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
