```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/gql.json
sed -i 's|cn=old_entry|gql-app|g' /etc/keycloak/clients/gql.json
cat /etc/keycloak/clients/gql.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/gql.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
