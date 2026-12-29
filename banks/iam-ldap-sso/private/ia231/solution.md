```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/grpc.json
sed -i 's|cn=old_entry|grpc-app|g' /etc/keycloak/clients/grpc.json
cat /etc/keycloak/clients/grpc.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/grpc.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
