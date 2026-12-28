```bash
grep -n 'LEGACY_DRIFT_ED108' /etc/dovecot/conf.d/90-gw.conf
sed -i 's|LEGACY_DRIFT_ED108|namespace gw|g' /etc/dovecot/conf.d/90-gw.conf
cat /etc/dovecot/conf.d/90-gw.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-gw.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED108`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
