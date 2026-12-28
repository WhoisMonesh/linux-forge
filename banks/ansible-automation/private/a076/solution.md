```bash
grep -n 'LEGACY_DRIFT_A076' /opt/ansible/group_vars/cron_jobs.yml
sed -i 's|LEGACY_DRIFT_A076|role_name: cron_jobs|g' /opt/ansible/group_vars/cron_jobs.yml
cat /opt/ansible/group_vars/cron_jobs.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/cron_jobs.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A076`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
