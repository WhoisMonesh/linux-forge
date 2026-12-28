```bash
grep -n 'LEGACY_DRIFT_ED122' /etc/dovecot/conf.d/90-map.conf
sed -i 's|LEGACY_DRIFT_ED122|namespace map|g' /etc/dovecot/conf.d/90-map.conf
cat /etc/dovecot/conf.d/90-map.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-map.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED122`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
