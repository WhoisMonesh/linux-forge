```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/key.json
sed -i 's|cn=old_entry|key-app|g' /etc/keycloak/clients/key.json
cat /etc/keycloak/clients/key.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/key.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
