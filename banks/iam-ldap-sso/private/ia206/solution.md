```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/chat.json
sed -i 's|cn=old_entry|chat-app|g' /etc/keycloak/clients/chat.json
cat /etc/keycloak/clients/chat.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/chat.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
