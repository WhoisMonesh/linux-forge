```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/cart.json
sed -i 's|cn=old_entry|cart-app|g' /etc/keycloak/clients/cart.json
cat /etc/keycloak/clients/cart.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/cart.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
