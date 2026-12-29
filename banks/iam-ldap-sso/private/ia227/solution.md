```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/fw.json
sed -i 's|cn=old_entry|fw-app|g' /etc/keycloak/clients/fw.json
cat /etc/keycloak/clients/fw.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/fw.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
