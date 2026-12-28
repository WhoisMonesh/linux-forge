```bash
grep -n 'LEGACY_DRIFT_IA229' /etc/keycloak/clients/git.json
sed -i 's|LEGACY_DRIFT_IA229|git-app|g' /etc/keycloak/clients/git.json
cat /etc/keycloak/clients/git.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/git.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA229`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
