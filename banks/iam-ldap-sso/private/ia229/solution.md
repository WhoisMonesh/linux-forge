```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/git.json
sed -i 's|cn=old_entry|git-app|g' /etc/keycloak/clients/git.json
cat /etc/keycloak/clients/git.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/git.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
