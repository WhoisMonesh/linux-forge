```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/alert.json
sed -i 's|cn=old_entry|alert-app|g' /etc/keycloak/clients/alert.json
cat /etc/keycloak/clients/alert.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/alert.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
