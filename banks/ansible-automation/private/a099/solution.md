```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_auditd.yml
---
- name: restart auditd
  ansible.builtin.service:
    name: auditd
    state: restarted
EOF
```
