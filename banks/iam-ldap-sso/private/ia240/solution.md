```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/inv.json
sed -i 's|cn=old_entry|inv-app|g' /etc/keycloak/clients/inv.json
cat /etc/keycloak/clients/inv.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/inv.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
