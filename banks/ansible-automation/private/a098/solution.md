```bash
grep -n 'LEGACY_DRIFT_A098' /opt/ansible/handlers/restart_loki.yml
sed -i 's|LEGACY_DRIFT_A098|restart loki|g' /opt/ansible/handlers/restart_loki.yml
cat /opt/ansible/handlers/restart_loki.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_loki.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A098`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
