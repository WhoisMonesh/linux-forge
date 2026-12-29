```bash
grep -n 'deprecated_pkg' /opt/ansible/group_vars/loki_agent.yml
sed -i 's|deprecated_pkg|role_name: loki_agent|g' /opt/ansible/group_vars/loki_agent.yml
cat /opt/ansible/group_vars/loki_agent.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/loki_agent.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
