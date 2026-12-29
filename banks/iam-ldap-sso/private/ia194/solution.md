```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/auto.json
sed -i 's|cn=old_entry|auto-app|g' /etc/keycloak/clients/auto.json
cat /etc/keycloak/clients/auto.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/auto.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
