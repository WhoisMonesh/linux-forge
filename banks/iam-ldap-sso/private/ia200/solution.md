```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/bus.json
sed -i 's|cn=old_entry|bus-app|g' /etc/keycloak/clients/bus.json
cat /etc/keycloak/clients/bus.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/bus.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
