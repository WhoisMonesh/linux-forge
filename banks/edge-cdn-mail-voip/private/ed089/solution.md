```bash
grep -n 'LEGACY_DRIFT_ED089' /etc/dovecot/conf.d/90-data.conf
sed -i 's|LEGACY_DRIFT_ED089|namespace data|g' /etc/dovecot/conf.d/90-data.conf
cat /etc/dovecot/conf.d/90-data.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-data.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
