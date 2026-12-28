```bash
grep -n 'LEGACY_DRIFT_A074' /opt/ansible/group_vars/user_mgmt.yml
sed -i 's|LEGACY_DRIFT_A074|role_name: user_mgmt|g' /opt/ansible/group_vars/user_mgmt.yml
cat /opt/ansible/group_vars/user_mgmt.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/user_mgmt.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
