```bash
grep -n 'LEGACY_DRIFT_A085' /opt/ansible/group_vars/blue_green.yml
sed -i 's|LEGACY_DRIFT_A085|role_name: blue_green|g' /opt/ansible/group_vars/blue_green.yml
cat /opt/ansible/group_vars/blue_green.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/blue_green.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A085`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
