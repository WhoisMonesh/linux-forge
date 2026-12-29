```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/edge.json
sed -i 's|cn=old_entry|edge-app|g' /etc/keycloak/clients/edge.json
cat /etc/keycloak/clients/edge.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/edge.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
