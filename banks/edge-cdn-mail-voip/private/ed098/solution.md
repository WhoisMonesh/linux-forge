```bash
grep -n 'LEGACY_DRIFT_ED098' /etc/dovecot/conf.d/90-file.conf
sed -i 's|LEGACY_DRIFT_ED098|namespace file|g' /etc/dovecot/conf.d/90-file.conf
cat /etc/dovecot/conf.d/90-file.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-file.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED098`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
