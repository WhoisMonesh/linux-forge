```bash
grep -n 'LEGACY_DRIFT_IA231' /etc/keycloak/clients/grpc.json
sed -i 's|LEGACY_DRIFT_IA231|grpc-app|g' /etc/keycloak/clients/grpc.json
cat /etc/keycloak/clients/grpc.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/grpc.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA231`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
