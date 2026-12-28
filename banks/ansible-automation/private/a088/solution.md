```bash
grep -n 'LEGACY_DRIFT_A088' /opt/ansible/handlers/restart_nginx.yml
sed -i 's|LEGACY_DRIFT_A088|restart nginx|g' /opt/ansible/handlers/restart_nginx.yml
cat /opt/ansible/handlers/restart_nginx.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_nginx.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
