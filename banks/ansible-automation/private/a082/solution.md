```bash
grep -n 'LEGACY_DRIFT_A082' /opt/ansible/group_vars/swap_setup.yml
sed -i 's|LEGACY_DRIFT_A082|role_name: swap_setup|g' /opt/ansible/group_vars/swap_setup.yml
cat /opt/ansible/group_vars/swap_setup.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/swap_setup.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
