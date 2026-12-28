```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/configure-cron.yml
---
- name: Manage Production Crontab Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute configure-cron
      ansible.builtin.debug:
        msg: "Applying cron"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/configure-cron.yml
```
