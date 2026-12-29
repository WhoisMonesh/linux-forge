```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/hr.json
sed -i 's|cn=old_entry|hr-app|g' /etc/keycloak/clients/hr.json
cat /etc/keycloak/clients/hr.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/hr.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
