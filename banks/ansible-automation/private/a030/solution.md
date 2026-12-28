```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-postgres.yml
---
- name: Deploy PostgreSQL Server Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-postgres
      ansible.builtin.debug:
        msg: "Applying postgresql"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/install-postgres.yml
```
