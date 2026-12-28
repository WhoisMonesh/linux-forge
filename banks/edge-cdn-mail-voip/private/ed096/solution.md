```bash
grep -n 'LEGACY_DRIFT_ED096' /etc/dovecot/conf.d/90-exp.conf
sed -i 's|LEGACY_DRIFT_ED096|namespace exp|g' /etc/dovecot/conf.d/90-exp.conf
cat /etc/dovecot/conf.d/90-exp.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-exp.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED096`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
