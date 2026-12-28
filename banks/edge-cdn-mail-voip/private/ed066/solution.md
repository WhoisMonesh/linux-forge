```bash
grep -n 'LEGACY_DRIFT_ED066' /etc/dovecot/conf.d/90-api.conf
sed -i 's|LEGACY_DRIFT_ED066|namespace api|g' /etc/dovecot/conf.d/90-api.conf
cat /etc/dovecot/conf.d/90-api.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-api.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
