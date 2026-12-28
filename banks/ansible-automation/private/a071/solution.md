```bash
grep -n 'LEGACY_DRIFT_A071' /opt/ansible/group_vars/ufw_policy.yml
sed -i 's|LEGACY_DRIFT_A071|role_name: ufw_policy|g' /opt/ansible/group_vars/ufw_policy.yml
cat /opt/ansible/group_vars/ufw_policy.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/ufw_policy.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A071`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
