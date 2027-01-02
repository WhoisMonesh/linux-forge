```bash
grep -n 'keepalive_disabled' /etc/cron.d/ldap-sync
sed -i 's|keepalive_disabled|15 2 * * * root /usr/local/bin/ldap-sync.sh|g' /etc/cron.d/ldap-sync
cat /etc/cron.d/ldap-sync
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/ldap-sync` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
