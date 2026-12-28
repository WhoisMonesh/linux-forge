```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_prometheus.yml
---
- name: restart prometheus
  ansible.builtin.service:
    name: prometheus
    state: restarted
EOF
```
