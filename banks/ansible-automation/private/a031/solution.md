```bash
grep -n 'legacy_pkg' /opt/ansible/playbooks/install-redis.yml
sed -i 's|legacy_pkg|redis-server|g' /opt/ansible/playbooks/install-redis.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/install-redis.yml
cat /opt/ansible/playbooks/install-redis.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/install-redis.yml` contained a drifted/misconfigured value (`legacy_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
