```bash
grep -n 'LEGACY_DRIFT_IA241' /etc/keycloak/clients/job.json
sed -i 's|LEGACY_DRIFT_IA241|job-app|g' /etc/keycloak/clients/job.json
cat /etc/keycloak/clients/job.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/job.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA241`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
