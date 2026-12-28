```bash
grep -n 'LEGACY_DRIFT_ED074' /etc/dovecot/conf.d/90-blob.conf
sed -i 's|LEGACY_DRIFT_ED074|namespace blob|g' /etc/dovecot/conf.d/90-blob.conf
cat /etc/dovecot/conf.d/90-blob.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-blob.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
