```bash
grep -n 'LEGACY_DRIFT_ED090' /etc/dovecot/conf.d/90-db.conf
sed -i 's|LEGACY_DRIFT_ED090|namespace db|g' /etc/dovecot/conf.d/90-db.conf
cat /etc/dovecot/conf.d/90-db.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-db.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
