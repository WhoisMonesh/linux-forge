```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/idx.json
sed -i 's|cn=old_entry|idx-app|g' /etc/keycloak/clients/idx.json
cat /etc/keycloak/clients/idx.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/idx.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
