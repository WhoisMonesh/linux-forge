```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/ing.json
sed -i 's|cn=old_entry|ing-app|g' /etc/keycloak/clients/ing.json
cat /etc/keycloak/clients/ing.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/ing.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
