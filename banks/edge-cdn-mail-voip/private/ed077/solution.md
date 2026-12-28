```bash
grep -n 'LEGACY_DRIFT_ED077' /etc/dovecot/conf.d/90-cache.conf
sed -i 's|LEGACY_DRIFT_ED077|namespace cache|g' /etc/dovecot/conf.d/90-cache.conf
cat /etc/dovecot/conf.d/90-cache.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-cache.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
