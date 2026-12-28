```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_sshd.yml
---
- name: restart sshd
  ansible.builtin.service:
    name: sshd
    state: restarted
EOF
```
