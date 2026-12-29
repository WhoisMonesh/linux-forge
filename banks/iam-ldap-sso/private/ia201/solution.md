```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/cache.json
sed -i 's|cn=old_entry|cache-app|g' /etc/keycloak/clients/cache.json
cat /etc/keycloak/clients/cache.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/cache.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
