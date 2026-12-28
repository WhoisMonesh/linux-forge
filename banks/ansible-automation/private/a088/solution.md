```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_nginx.yml
---
- name: restart nginx
  ansible.builtin.service:
    name: nginx
    state: restarted
EOF
```
