```bash
grep -n 'LEGACY_DRIFT_ED088' /etc/dovecot/conf.d/90-cron.conf
sed -i 's|LEGACY_DRIFT_ED088|namespace cron|g' /etc/dovecot/conf.d/90-cron.conf
cat /etc/dovecot/conf.d/90-cron.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-cron.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
