```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/flag.json
sed -i 's|cn=old_entry|flag-app|g' /etc/keycloak/clients/flag.json
cat /etc/keycloak/clients/flag.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/flag.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
