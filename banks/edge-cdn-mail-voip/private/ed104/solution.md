```bash
grep -n 'LEGACY_DRIFT_ED104' /etc/dovecot/conf.d/90-geo.conf
sed -i 's|LEGACY_DRIFT_ED104|namespace geo|g' /etc/dovecot/conf.d/90-geo.conf
cat /etc/dovecot/conf.d/90-geo.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-geo.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED104`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
