```bash
grep -n 'LEGACY_DRIFT_IA088' /etc/krb5.conf.d/cron.conf
sed -i 's|LEGACY_DRIFT_IA088|CRON.INTERNAL|g' /etc/krb5.conf.d/cron.conf
cat /etc/krb5.conf.d/cron.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/cron.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
