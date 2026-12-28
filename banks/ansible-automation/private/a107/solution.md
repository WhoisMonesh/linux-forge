```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_elasticsearch.yml
---
- name: restart elasticsearch
  ansible.builtin.service:
    name: elasticsearch
    state: restarted
EOF
```
