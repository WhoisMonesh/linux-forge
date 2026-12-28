```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-node-exp.yml
---
- name: Deploy Node Exporter Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-node-exp
      ansible.builtin.debug:
        msg: "Applying node_exporter"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/install-node-exp.yml
```
