```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/batch.json
sed -i 's|cn=old_entry|batch-app|g' /etc/keycloak/clients/batch.json
cat /etc/keycloak/clients/batch.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/batch.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
