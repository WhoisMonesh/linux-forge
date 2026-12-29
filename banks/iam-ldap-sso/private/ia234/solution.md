```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/hook.json
sed -i 's|cn=old_entry|hook-app|g' /etc/keycloak/clients/hook.json
cat /etc/keycloak/clients/hook.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/hook.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
