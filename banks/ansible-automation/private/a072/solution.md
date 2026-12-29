```bash
grep -n 'deprecated_pkg' /opt/ansible/group_vars/auditd_cis.yml
sed -i 's|deprecated_pkg|role_name: auditd_cis|g' /opt/ansible/group_vars/auditd_cis.yml
cat /opt/ansible/group_vars/auditd_cis.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/auditd_cis.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
