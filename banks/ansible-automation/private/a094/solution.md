```bash
grep -n 'LEGACY_DRIFT_A094' /opt/ansible/handlers/restart_docker.yml
sed -i 's|LEGACY_DRIFT_A094|restart docker|g' /opt/ansible/handlers/restart_docker.yml
cat /opt/ansible/handlers/restart_docker.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_docker.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A094`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
