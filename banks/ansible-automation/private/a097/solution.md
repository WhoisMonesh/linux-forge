```bash
grep -n 'LEGACY_DRIFT_A097' /opt/ansible/handlers/restart_grafana.yml
sed -i 's|LEGACY_DRIFT_A097|restart grafana|g' /opt/ansible/handlers/restart_grafana.yml
cat /opt/ansible/handlers/restart_grafana.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_grafana.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
