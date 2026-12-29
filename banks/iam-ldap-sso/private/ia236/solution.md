```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/iam.json
sed -i 's|cn=old_entry|iam-app|g' /etc/keycloak/clients/iam.json
cat /etc/keycloak/clients/iam.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/iam.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
