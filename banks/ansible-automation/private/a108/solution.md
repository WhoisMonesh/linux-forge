```bash
grep -n 'LEGACY_DRIFT_A108' /opt/ansible/handlers/restart_kibana.yml
sed -i 's|LEGACY_DRIFT_A108|restart kibana|g' /opt/ansible/handlers/restart_kibana.yml
cat /opt/ansible/handlers/restart_kibana.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_kibana.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A108`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
