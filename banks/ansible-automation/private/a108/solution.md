```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_kibana.yml
---
- name: restart kibana
  ansible.builtin.service:
    name: kibana
    state: restarted
EOF
```
