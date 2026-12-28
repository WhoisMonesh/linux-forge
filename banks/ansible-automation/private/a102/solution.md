```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/reload_ufw.yml
---
- name: reload ufw
  ansible.builtin.service:
    name: ufw
    state: reloaded
EOF
```
