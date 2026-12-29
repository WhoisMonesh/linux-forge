```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/core.json
sed -i 's|cn=old_entry|core-app|g' /etc/keycloak/clients/core.json
cat /etc/keycloak/clients/core.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/core.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
