```bash
grep -n 'LEGACY_DRIFT_ED120' /etc/dovecot/conf.d/90-log.conf
sed -i 's|LEGACY_DRIFT_ED120|namespace log|g' /etc/dovecot/conf.d/90-log.conf
cat /etc/dovecot/conf.d/90-log.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-log.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED120`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
