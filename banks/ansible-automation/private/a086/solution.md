```bash
grep -n 'legacy_pkg' /opt/ansible/group_vars/k3s_server.yml
sed -i 's|legacy_pkg|role_name: k3s_server|g' /opt/ansible/group_vars/k3s_server.yml
cat /opt/ansible/group_vars/k3s_server.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/k3s_server.yml` contained a drifted/misconfigured value (`legacy_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
