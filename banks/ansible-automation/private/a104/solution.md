```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_haproxy.yml
---
- name: restart haproxy
  ansible.builtin.service:
    name: haproxy
    state: restarted
EOF
```
