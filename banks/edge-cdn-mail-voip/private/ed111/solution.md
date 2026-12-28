```bash
grep -n 'LEGACY_DRIFT_ED111' /etc/dovecot/conf.d/90-hr.conf
sed -i 's|LEGACY_DRIFT_ED111|namespace hr|g' /etc/dovecot/conf.d/90-hr.conf
cat /etc/dovecot/conf.d/90-hr.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-hr.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED111`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
