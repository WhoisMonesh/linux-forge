```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_redis.yml
---
- name: restart redis
  ansible.builtin.service:
    name: redis
    state: restarted
EOF
```
