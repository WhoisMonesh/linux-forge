```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/blob.json
sed -i 's|cn=old_entry|blob-app|g' /etc/keycloak/clients/blob.json
cat /etc/keycloak/clients/blob.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/blob.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
