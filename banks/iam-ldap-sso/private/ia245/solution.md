```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/mail.json
sed -i 's|cn=old_entry|mail-app|g' /etc/keycloak/clients/mail.json
cat /etc/keycloak/clients/mail.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/mail.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
