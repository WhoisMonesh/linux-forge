```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/configure-sudoers.yml
---
- name: Manage Drop-in Sudoers Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute configure-sudoers
      ansible.builtin.debug:
        msg: "Applying sudoers.d"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/configure-sudoers.yml
```
