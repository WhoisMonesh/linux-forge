```bash
grep -n 'LEGACY_DRIFT_IA206' /etc/keycloak/clients/chat.json
sed -i 's|LEGACY_DRIFT_IA206|chat-app|g' /etc/keycloak/clients/chat.json
cat /etc/keycloak/clients/chat.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/chat.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA206`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
