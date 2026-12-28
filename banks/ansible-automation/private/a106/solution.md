```bash
grep -n 'LEGACY_DRIFT_A106' /opt/ansible/handlers/restart_kafka.yml
sed -i 's|LEGACY_DRIFT_A106|restart kafka|g' /opt/ansible/handlers/restart_kafka.yml
cat /opt/ansible/handlers/restart_kafka.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_kafka.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A106`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
