```bash
grep -n 'LEGACY_DRIFT_IA192' /etc/keycloak/clients/arch.json
sed -i 's|LEGACY_DRIFT_IA192|arch-app|g' /etc/keycloak/clients/arch.json
cat /etc/keycloak/clients/arch.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/arch.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA192`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
