```bash
grep -n 'LEGACY_DRIFT_A086' /opt/ansible/group_vars/k3s_server.yml
sed -i 's|LEGACY_DRIFT_A086|role_name: k3s_server|g' /opt/ansible/group_vars/k3s_server.yml
cat /opt/ansible/group_vars/k3s_server.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/k3s_server.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
