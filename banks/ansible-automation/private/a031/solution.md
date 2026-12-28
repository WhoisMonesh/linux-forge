```bash
grep -n 'LEGACY_DRIFT_A031' /opt/ansible/playbooks/install-redis.yml
sed -i 's|LEGACY_DRIFT_A031|redis-server|g' /opt/ansible/playbooks/install-redis.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/install-redis.yml
cat /opt/ansible/playbooks/install-redis.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/install-redis.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A031`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
