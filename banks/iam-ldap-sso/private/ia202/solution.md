```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/calc.json
sed -i 's|cn=old_entry|calc-app|g' /etc/keycloak/clients/calc.json
cat /etc/keycloak/clients/calc.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/calc.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
