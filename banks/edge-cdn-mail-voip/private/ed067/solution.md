```bash
grep -n 'LEGACY_DRIFT_ED067' /etc/dovecot/conf.d/90-app.conf
sed -i 's|LEGACY_DRIFT_ED067|namespace app|g' /etc/dovecot/conf.d/90-app.conf
cat /etc/dovecot/conf.d/90-app.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-app.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED067`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
