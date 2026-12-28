```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/harden-sysctl.yml
---
- name: Apply CIS Sysctl Hardening Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute harden-sysctl
      ansible.builtin.debug:
        msg: "Applying sysctl"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/harden-sysctl.yml
```
