```bash
grep -n 'LEGACY_DRIFT_A073' /opt/ansible/group_vars/sysctl_tuning.yml
sed -i 's|LEGACY_DRIFT_A073|role_name: sysctl_tuning|g' /opt/ansible/group_vars/sysctl_tuning.yml
cat /opt/ansible/group_vars/sysctl_tuning.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/sysctl_tuning.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
