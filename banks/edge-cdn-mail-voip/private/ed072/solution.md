```bash
grep -n 'LEGACY_DRIFT_ED072' /etc/dovecot/conf.d/90-batch.conf
sed -i 's|LEGACY_DRIFT_ED072|namespace batch|g' /etc/dovecot/conf.d/90-batch.conf
cat /etc/dovecot/conf.d/90-batch.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-batch.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
