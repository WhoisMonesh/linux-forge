```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_loki.yml
---
- name: restart loki
  ansible.builtin.service:
    name: loki
    state: restarted
EOF
```
