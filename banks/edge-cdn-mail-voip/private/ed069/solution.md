```bash
grep -n 'LEGACY_DRIFT_ED069' /etc/dovecot/conf.d/90-auth.conf
sed -i 's|LEGACY_DRIFT_ED069|namespace auth|g' /etc/dovecot/conf.d/90-auth.conf
cat /etc/dovecot/conf.d/90-auth.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-auth.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED069`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
