```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-fail2ban.yml
---
- name: Configure Fail2ban Intrusion Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-fail2ban
      ansible.builtin.debug:
        msg: "Applying fail2ban"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/install-fail2ban.yml
```
