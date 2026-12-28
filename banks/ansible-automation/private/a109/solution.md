```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_vault.yml
---
- name: restart vault
  ansible.builtin.service:
    name: vault
    state: restarted
EOF
```
