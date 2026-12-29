```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/file.json
sed -i 's|cn=old_entry|file-app|g' /etc/keycloak/clients/file.json
cat /etc/keycloak/clients/file.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/file.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
