```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/gw.json
sed -i 's|cn=old_entry|gw-app|g' /etc/keycloak/clients/gw.json
cat /etc/keycloak/clients/gw.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/gw.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
