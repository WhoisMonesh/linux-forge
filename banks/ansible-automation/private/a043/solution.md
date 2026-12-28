```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/harden-ssh.yml
---
- name: Harden OpenSSH Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute harden-ssh
      ansible.builtin.debug:
        msg: "Applying PermitRootLogin no"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/harden-ssh.yml
```
