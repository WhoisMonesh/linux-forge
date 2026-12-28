```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/reload_nginx.yml
---
- name: reload nginx
  ansible.builtin.service:
    name: nginx
    state: reloaded
EOF
```
