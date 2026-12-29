```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/flow.json
sed -i 's|cn=old_entry|flow-app|g' /etc/keycloak/clients/flow.json
cat /etc/keycloak/clients/flow.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/flow.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
