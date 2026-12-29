```bash
grep -n 'deprecated_mw_val' /etc/cron.d/ldap-sync
sed -i 's|deprecated_mw_val|15 2 * * * root /usr/local/bin/ldap-sync.sh|g' /etc/cron.d/ldap-sync
cat /etc/cron.d/ldap-sync
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/ldap-sync` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
