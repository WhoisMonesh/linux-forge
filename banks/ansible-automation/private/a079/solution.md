```bash
grep -n 'legacy_pkg' /opt/ansible/group_vars/logrotate_app.yml
sed -i 's|legacy_pkg|role_name: logrotate_app|g' /opt/ansible/group_vars/logrotate_app.yml
cat /opt/ansible/group_vars/logrotate_app.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/logrotate_app.yml` contained a drifted/misconfigured value (`legacy_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
