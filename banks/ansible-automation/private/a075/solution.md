```bash
grep -n 'LEGACY_DRIFT_A075' /opt/ansible/group_vars/sudoers_mgmt.yml
sed -i 's|LEGACY_DRIFT_A075|role_name: sudoers_mgmt|g' /opt/ansible/group_vars/sudoers_mgmt.yml
cat /opt/ansible/group_vars/sudoers_mgmt.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/sudoers_mgmt.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A075`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
