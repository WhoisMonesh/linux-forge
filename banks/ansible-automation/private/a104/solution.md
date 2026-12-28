```bash
grep -n 'LEGACY_DRIFT_A104' /opt/ansible/handlers/restart_haproxy.yml
sed -i 's|LEGACY_DRIFT_A104|restart haproxy|g' /opt/ansible/handlers/restart_haproxy.yml
cat /opt/ansible/handlers/restart_haproxy.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_haproxy.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A104`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
