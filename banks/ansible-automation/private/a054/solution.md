```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/deploy-webapp.yml
---
- name: Zero-Downtime Webapp Deploy Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute deploy-webapp
      ansible.builtin.debug:
        msg: "Applying git"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/deploy-webapp.yml
```
