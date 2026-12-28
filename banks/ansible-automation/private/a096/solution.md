```bash
grep -n 'LEGACY_DRIFT_A096' /opt/ansible/handlers/restart_prometheus.yml
sed -i 's|LEGACY_DRIFT_A096|restart prometheus|g' /opt/ansible/handlers/restart_prometheus.yml
cat /opt/ansible/handlers/restart_prometheus.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_prometheus.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A096`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
