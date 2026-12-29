```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/cron.json
sed -i 's|cn=old_entry|cron-app|g' /etc/keycloak/clients/cron.json
cat /etc/keycloak/clients/cron.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/cron.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
