```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/data.json
sed -i 's|cn=old_entry|data-app|g' /etc/keycloak/clients/data.json
cat /etc/keycloak/clients/data.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/data.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
