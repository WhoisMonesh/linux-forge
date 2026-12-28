```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_docker.yml
---
- name: restart docker
  ansible.builtin.service:
    name: docker
    state: restarted
EOF
```
