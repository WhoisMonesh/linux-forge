```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/configure-ntp.yml
---
- name: Configure NTP Time Sync Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute configure-ntp
      ansible.builtin.debug:
        msg: "Applying chrony"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/configure-ntp.yml
```
