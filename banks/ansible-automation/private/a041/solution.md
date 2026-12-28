```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-tmux.yml
---
- name: Install Tmux Multiplexer Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-tmux
      ansible.builtin.debug:
        msg: "Applying tmux"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/install-tmux.yml
```
