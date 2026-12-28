```bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/reload_sshd.yml
---
- name: reload sshd
  ansible.builtin.service:
    name: sshd
    state: reloaded
EOF
```
