```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-rsync.yml
---
- name: Install Rsync Sync Tool Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-rsync
      ansible.builtin.debug:
        msg: "Applying rsync"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/install-rsync.yml
```
