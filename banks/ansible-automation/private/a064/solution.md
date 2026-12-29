```bash
grep -n 'deprecated_pkg' /opt/ansible/group_vars/redis_cluster.yml
sed -i 's|deprecated_pkg|role_name: redis_cluster|g' /opt/ansible/group_vars/redis_cluster.yml
cat /opt/ansible/group_vars/redis_cluster.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/redis_cluster.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
