```bash
grep -n 'LEGACY_DRIFT_IA203' /etc/keycloak/clients/cart.json
sed -i 's|LEGACY_DRIFT_IA203|cart-app|g' /etc/keycloak/clients/cart.json
cat /etc/keycloak/clients/cart.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/cart.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA203`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
