```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_consul.yml
---
- name: restart consul
  ansible.builtin.service:
    name: consul
    state: restarted
EOF
```
