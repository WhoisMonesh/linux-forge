```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/bill.json
sed -i 's|cn=old_entry|bill-app|g' /etc/keycloak/clients/bill.json
cat /etc/keycloak/clients/bill.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/bill.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
