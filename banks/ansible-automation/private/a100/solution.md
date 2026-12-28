```bash
grep -n 'LEGACY_DRIFT_A100' /opt/ansible/handlers/restart_cron.yml
sed -i 's|LEGACY_DRIFT_A100|restart cron|g' /opt/ansible/handlers/restart_cron.yml
cat /opt/ansible/handlers/restart_cron.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_cron.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
