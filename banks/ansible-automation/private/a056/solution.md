```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/backup-db.yml
---
- name: Automated DB Backup Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute backup-db
      ansible.builtin.debug:
        msg: "Applying pg_dump"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/backup-db.yml
```
