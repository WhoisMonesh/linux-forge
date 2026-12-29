```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/cli.json
sed -i 's|cn=old_entry|cli-app|g' /etc/keycloak/clients/cli.json
cat /etc/keycloak/clients/cli.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/cli.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
