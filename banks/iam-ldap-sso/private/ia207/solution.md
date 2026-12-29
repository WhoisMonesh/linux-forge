```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/ci.json
sed -i 's|cn=old_entry|ci-app|g' /etc/keycloak/clients/ci.json
cat /etc/keycloak/clients/ci.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/ci.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
