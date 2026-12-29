```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/crm.json
sed -i 's|cn=old_entry|crm-app|g' /etc/keycloak/clients/crm.json
cat /etc/keycloak/clients/crm.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/crm.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
