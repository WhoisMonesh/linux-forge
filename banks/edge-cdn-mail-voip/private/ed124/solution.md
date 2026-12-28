```bash
grep -n 'LEGACY_DRIFT_ED124' /etc/dovecot/conf.d/90-meta.conf
sed -i 's|LEGACY_DRIFT_ED124|namespace meta|g' /etc/dovecot/conf.d/90-meta.conf
cat /etc/dovecot/conf.d/90-meta.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-meta.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED124`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
