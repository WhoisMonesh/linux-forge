```bash
grep -n 'LEGACY_DRIFT_ED121' /etc/dovecot/conf.d/90-mail.conf
sed -i 's|LEGACY_DRIFT_ED121|namespace mail|g' /etc/dovecot/conf.d/90-mail.conf
cat /etc/dovecot/conf.d/90-mail.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-mail.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED121`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
