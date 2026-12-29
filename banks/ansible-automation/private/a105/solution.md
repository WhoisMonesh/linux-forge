```bash
grep -n 'deprecated_pkg' /opt/ansible/handlers/restart_traefik.yml
sed -i 's|deprecated_pkg|restart traefik|g' /opt/ansible/handlers/restart_traefik.yml
cat /opt/ansible/handlers/restart_traefik.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_traefik.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
