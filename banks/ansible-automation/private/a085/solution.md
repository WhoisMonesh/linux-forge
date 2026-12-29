```bash
grep -n 'deprecated_pkg' /opt/ansible/group_vars/blue_green.yml
sed -i 's|deprecated_pkg|role_name: blue_green|g' /opt/ansible/group_vars/blue_green.yml
cat /opt/ansible/group_vars/blue_green.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/blue_green.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
