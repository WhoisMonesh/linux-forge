```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/reload_systemd.yml
---
- name: reload systemd
  ansible.builtin.service:
    name: systemd
    state: reloaded
EOF
```
