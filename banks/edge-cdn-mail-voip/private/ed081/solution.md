```bash
grep -n 'LEGACY_DRIFT_ED081' /etc/dovecot/conf.d/90-cert.conf
sed -i 's|LEGACY_DRIFT_ED081|namespace cert|g' /etc/dovecot/conf.d/90-cert.conf
cat /etc/dovecot/conf.d/90-cert.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-cert.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
