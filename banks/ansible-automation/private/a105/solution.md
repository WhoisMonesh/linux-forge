```bash
grep -n 'LEGACY_DRIFT_A105' /opt/ansible/handlers/restart_traefik.yml
sed -i 's|LEGACY_DRIFT_A105|restart traefik|g' /opt/ansible/handlers/restart_traefik.yml
cat /opt/ansible/handlers/restart_traefik.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_traefik.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A105`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
