```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/img.json
sed -i 's|cn=old_entry|img-app|g' /etc/keycloak/clients/img.json
cat /etc/keycloak/clients/img.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/img.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
