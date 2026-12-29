```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/exp.json
sed -i 's|cn=old_entry|exp-app|g' /etc/keycloak/clients/exp.json
cat /etc/keycloak/clients/exp.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/exp.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
