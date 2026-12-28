```bash
grep -n 'LEGACY_DRIFT_A087' /opt/ansible/group_vars/k3s_agent.yml
sed -i 's|LEGACY_DRIFT_A087|role_name: k3s_agent|g' /opt/ansible/group_vars/k3s_agent.yml
cat /opt/ansible/group_vars/k3s_agent.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/k3s_agent.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A087`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
