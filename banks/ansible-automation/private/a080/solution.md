```bash
grep -n 'deprecated_pkg' /opt/ansible/group_vars/ntp_chrony.yml
sed -i 's|deprecated_pkg|role_name: ntp_chrony|g' /opt/ansible/group_vars/ntp_chrony.yml
cat /opt/ansible/group_vars/ntp_chrony.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/ntp_chrony.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
