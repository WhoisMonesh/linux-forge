```bash
grep -n 'LEGACY_DRIFT_ED092' /etc/dovecot/conf.d/90-docs.conf
sed -i 's|LEGACY_DRIFT_ED092|namespace docs|g' /etc/dovecot/conf.d/90-docs.conf
cat /etc/dovecot/conf.d/90-docs.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-docs.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED092`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
