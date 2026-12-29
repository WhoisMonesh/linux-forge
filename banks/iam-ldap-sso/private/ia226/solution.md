```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/form.json
sed -i 's|cn=old_entry|form-app|g' /etc/keycloak/clients/form.json
cat /etc/keycloak/clients/form.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/form.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
