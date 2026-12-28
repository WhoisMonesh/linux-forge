```bash
grep -n 'LEGACY_DRIFT_A110' /opt/ansible/handlers/restart_consul.yml
sed -i 's|LEGACY_DRIFT_A110|restart consul|g' /opt/ansible/handlers/restart_consul.yml
cat /opt/ansible/handlers/restart_consul.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_consul.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A110`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
