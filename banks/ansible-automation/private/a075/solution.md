```bash
grep -n 'deprecated_pkg' /opt/ansible/group_vars/sudoers_mgmt.yml
sed -i 's|deprecated_pkg|role_name: sudoers_mgmt|g' /opt/ansible/group_vars/sudoers_mgmt.yml
cat /opt/ansible/group_vars/sudoers_mgmt.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/sudoers_mgmt.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
