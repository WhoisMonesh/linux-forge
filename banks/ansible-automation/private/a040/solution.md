```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-htop.yml
---
- name: Install Htop Diagnostics Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-htop
      ansible.builtin.debug:
        msg: "Applying htop"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/install-htop.yml
```
