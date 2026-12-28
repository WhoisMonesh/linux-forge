```bash
grep -n 'LEGACY_DRIFT_A070' /opt/ansible/group_vars/ssh_hardening.yml
sed -i 's|LEGACY_DRIFT_A070|role_name: ssh_hardening|g' /opt/ansible/group_vars/ssh_hardening.yml
cat /opt/ansible/group_vars/ssh_hardening.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/ssh_hardening.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A070`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
