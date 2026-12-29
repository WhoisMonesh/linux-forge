```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/api.json
sed -i 's|cn=old_entry|api-app|g' /etc/keycloak/clients/api.json
cat /etc/keycloak/clients/api.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/api.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
