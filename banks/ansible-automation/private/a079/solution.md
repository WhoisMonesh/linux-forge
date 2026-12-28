```bash
grep -n 'LEGACY_DRIFT_A079' /opt/ansible/group_vars/logrotate_app.yml
sed -i 's|LEGACY_DRIFT_A079|role_name: logrotate_app|g' /opt/ansible/group_vars/logrotate_app.yml
cat /opt/ansible/group_vars/logrotate_app.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/logrotate_app.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
