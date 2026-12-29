```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/auth.json
sed -i 's|cn=old_entry|auth-app|g' /etc/keycloak/clients/auth.json
cat /etc/keycloak/clients/auth.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/auth.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
