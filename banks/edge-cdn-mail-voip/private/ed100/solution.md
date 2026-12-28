```bash
grep -n 'LEGACY_DRIFT_ED100' /etc/dovecot/conf.d/90-flag.conf
sed -i 's|LEGACY_DRIFT_ED100|namespace flag|g' /etc/dovecot/conf.d/90-flag.conf
cat /etc/dovecot/conf.d/90-flag.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-flag.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
