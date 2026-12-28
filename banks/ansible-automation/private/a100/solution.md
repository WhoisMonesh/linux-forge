```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_cron.yml
---
- name: restart cron
  ansible.builtin.service:
    name: cron
    state: restarted
EOF
```
