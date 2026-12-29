```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/fin.json
sed -i 's|cn=old_entry|fin-app|g' /etc/keycloak/clients/fin.json
cat /etc/keycloak/clients/fin.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/fin.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
