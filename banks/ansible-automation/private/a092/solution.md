```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_postgresql.yml
---
- name: restart postgresql
  ansible.builtin.service:
    name: postgresql
    state: restarted
EOF
```
