```bash
grep -n 'LEGACY_DRIFT_A078' /opt/ansible/group_vars/backup_s3.yml
sed -i 's|LEGACY_DRIFT_A078|role_name: backup_s3|g' /opt/ansible/group_vars/backup_s3.yml
cat /opt/ansible/group_vars/backup_s3.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/backup_s3.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A078`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
