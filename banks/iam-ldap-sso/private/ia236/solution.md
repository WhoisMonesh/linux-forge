```bash
grep -n 'LEGACY_DRIFT_IA236' /etc/keycloak/clients/iam.json
sed -i 's|LEGACY_DRIFT_IA236|iam-app|g' /etc/keycloak/clients/iam.json
cat /etc/keycloak/clients/iam.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/iam.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA236`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
