```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-redis.yml
---
- name: Deploy Redis Cache Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-redis
      ansible.builtin.debug:
        msg: "Applying redis-server"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/install-redis.yml
```
