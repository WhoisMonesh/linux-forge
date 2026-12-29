```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/adm.json
sed -i 's|cn=old_entry|adm-app|g' /etc/keycloak/clients/adm.json
cat /etc/keycloak/clients/adm.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/adm.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
