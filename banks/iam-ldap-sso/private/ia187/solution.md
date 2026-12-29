```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/acct.json
sed -i 's|cn=old_entry|acct-app|g' /etc/keycloak/clients/acct.json
cat /etc/keycloak/clients/acct.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/acct.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
