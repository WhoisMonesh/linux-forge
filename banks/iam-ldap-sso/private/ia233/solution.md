```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/ha.json
sed -i 's|cn=old_entry|ha-app|g' /etc/keycloak/clients/ha.json
cat /etc/keycloak/clients/ha.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/ha.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
