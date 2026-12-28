```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/disable-ipv6.yml
---
- name: Disable IPv6 Kernel Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute disable-ipv6
      ansible.builtin.debug:
        msg: "Applying disable_ipv6"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/disable-ipv6.yml
```
