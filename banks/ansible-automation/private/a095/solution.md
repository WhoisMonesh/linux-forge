```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_fail2ban.yml
---
- name: restart fail2ban
  ansible.builtin.service:
    name: fail2ban
    state: restarted
EOF
```
