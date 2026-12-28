```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_traefik.yml
---
- name: restart traefik
  ansible.builtin.service:
    name: traefik
    state: restarted
EOF
```
