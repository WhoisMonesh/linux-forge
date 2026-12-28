```bash
grep -n 'LEGACY_DRIFT_IA070' /etc/krb5.conf.d/auto.conf
sed -i 's|LEGACY_DRIFT_IA070|AUTO.INTERNAL|g' /etc/krb5.conf.d/auto.conf
cat /etc/krb5.conf.d/auto.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/auto.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA070`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
