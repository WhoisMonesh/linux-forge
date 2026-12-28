```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_kafka.yml
---
- name: restart kafka
  ansible.builtin.service:
    name: kafka
    state: restarted
EOF
```
