```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/bak.json
sed -i 's|cn=old_entry|bak-app|g' /etc/keycloak/clients/bak.json
cat /etc/keycloak/clients/bak.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/bak.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
