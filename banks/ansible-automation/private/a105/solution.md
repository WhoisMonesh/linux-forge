```bash
grep -n 'legacy_pkg' /opt/ansible/handlers/restart_traefik.yml
sed -i 's|legacy_pkg|restart traefik|g' /opt/ansible/handlers/restart_traefik.yml
cat /opt/ansible/handlers/restart_traefik.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_traefik.yml` contained a drifted/misconfigured value (`legacy_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
