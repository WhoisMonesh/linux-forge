```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/docs.json
sed -i 's|cn=old_entry|docs-app|g' /etc/keycloak/clients/docs.json
cat /etc/keycloak/clients/docs.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/docs.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
