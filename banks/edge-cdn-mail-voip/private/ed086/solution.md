```bash
grep -n 'LEGACY_DRIFT_ED086' /etc/dovecot/conf.d/90-core.conf
sed -i 's|LEGACY_DRIFT_ED086|namespace core|g' /etc/dovecot/conf.d/90-core.conf
cat /etc/dovecot/conf.d/90-core.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-core.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
