```bash
grep -n 'LEGACY_DRIFT_ED102' /etc/dovecot/conf.d/90-form.conf
sed -i 's|LEGACY_DRIFT_ED102|namespace form|g' /etc/dovecot/conf.d/90-form.conf
cat /etc/dovecot/conf.d/90-form.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-form.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED102`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
