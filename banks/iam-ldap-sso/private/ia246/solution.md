```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/map.json
sed -i 's|cn=old_entry|map-app|g' /etc/keycloak/clients/map.json
cat /etc/keycloak/clients/map.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/map.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
