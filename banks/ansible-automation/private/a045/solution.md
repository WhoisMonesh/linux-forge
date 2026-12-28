```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/create-deploy-user.yml
---
- name: Onboard Deploy User Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute create-deploy-user
      ansible.builtin.debug:
        msg: "Applying deployer"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/create-deploy-user.yml
```
