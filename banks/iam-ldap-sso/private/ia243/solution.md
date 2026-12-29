```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/kiosk.json
sed -i 's|cn=old_entry|kiosk-app|g' /etc/keycloak/clients/kiosk.json
cat /etc/keycloak/clients/kiosk.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/kiosk.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
