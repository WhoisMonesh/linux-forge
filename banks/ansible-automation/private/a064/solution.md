```bash
grep -n 'LEGACY_DRIFT_A064' /opt/ansible/group_vars/redis_cluster.yml
sed -i 's|LEGACY_DRIFT_A064|role_name: redis_cluster|g' /opt/ansible/group_vars/redis_cluster.yml
cat /opt/ansible/group_vars/redis_cluster.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/redis_cluster.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A064`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
