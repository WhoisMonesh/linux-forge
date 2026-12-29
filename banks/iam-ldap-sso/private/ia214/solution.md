```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/db.json
sed -i 's|cn=old_entry|db-app|g' /etc/keycloak/clients/db.json
cat /etc/keycloak/clients/db.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/db.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
