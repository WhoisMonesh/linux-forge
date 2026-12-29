```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/cert.json
sed -i 's|cn=old_entry|cert-app|g' /etc/keycloak/clients/cert.json
cat /etc/keycloak/clients/cert.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/cert.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
