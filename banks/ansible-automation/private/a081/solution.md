```bash
grep -n 'LEGACY_DRIFT_A081' /opt/ansible/group_vars/hosts_sync.yml
sed -i 's|LEGACY_DRIFT_A081|role_name: hosts_sync|g' /opt/ansible/group_vars/hosts_sync.yml
cat /opt/ansible/group_vars/hosts_sync.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/hosts_sync.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
