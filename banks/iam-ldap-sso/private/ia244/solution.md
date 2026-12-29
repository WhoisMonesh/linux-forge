```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/log.json
sed -i 's|cn=old_entry|log-app|g' /etc/keycloak/clients/log.json
cat /etc/keycloak/clients/log.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/log.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
