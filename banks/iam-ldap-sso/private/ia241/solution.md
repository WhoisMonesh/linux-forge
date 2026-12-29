```bash
grep -n 'cn=old_entry' /etc/keycloak/clients/job.json
sed -i 's|cn=old_entry|job-app|g' /etc/keycloak/clients/job.json
cat /etc/keycloak/clients/job.json
```

**Root cause & fix:** The pre-staged file `/etc/keycloak/clients/job.json` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
