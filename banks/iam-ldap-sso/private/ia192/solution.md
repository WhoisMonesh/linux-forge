```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/arch.json
sed -i 's|cn=old_entry|arch-app|g' /etc/keycloak/clients/arch.json
cat /etc/keycloak/clients/arch.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/arch.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
