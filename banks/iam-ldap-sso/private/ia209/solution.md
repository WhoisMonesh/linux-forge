```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/cms.json
sed -i 's|cn=old_entry|cms-app|g' /etc/keycloak/clients/cms.json
cat /etc/keycloak/clients/cms.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/cms.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
