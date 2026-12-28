```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-ufw.yml
---
- name: Configure UFW Firewall Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-ufw
      ansible.builtin.debug:
        msg: "Applying ufw"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/install-ufw.yml
```
