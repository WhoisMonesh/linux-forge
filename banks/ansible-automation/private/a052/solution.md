```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/configure-fstab.yml
---
- name: Format & Mount Data Volume Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute configure-fstab
      ansible.builtin.debug:
        msg: "Applying mount"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/configure-fstab.yml
```
