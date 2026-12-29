```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/fed.json
sed -i 's|cn=old_entry|fed-app|g' /etc/keycloak/clients/fed.json
cat /etc/keycloak/clients/fed.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/fed.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
