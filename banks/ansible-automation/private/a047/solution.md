```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/configure-logrotate.yml
---
- name: Deploy Logrotate Policy Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute configure-logrotate
      ansible.builtin.debug:
        msg: "Applying logrotate"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/configure-logrotate.yml
```
