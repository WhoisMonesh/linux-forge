```bash
grep -n 'LEGACY_DRIFT_IA120' /etc/krb5.conf.d/log.conf
sed -i 's|LEGACY_DRIFT_IA120|LOG.INTERNAL|g' /etc/krb5.conf.d/log.conf
cat /etc/krb5.conf.d/log.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/log.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA120`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
