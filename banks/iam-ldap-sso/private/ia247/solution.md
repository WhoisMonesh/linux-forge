```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/mesh.json
sed -i 's|cn=old_entry|mesh-app|g' /etc/keycloak/clients/mesh.json
cat /etc/keycloak/clients/mesh.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/mesh.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
