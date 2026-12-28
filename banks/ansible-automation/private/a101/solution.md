```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_rsyslog.yml
---
- name: restart rsyslog
  ansible.builtin.service:
    name: rsyslog
    state: restarted
EOF
```
