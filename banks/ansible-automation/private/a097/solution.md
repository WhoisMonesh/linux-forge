```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_grafana.yml
---
- name: restart grafana
  ansible.builtin.service:
    name: grafana
    state: restarted
EOF
```
