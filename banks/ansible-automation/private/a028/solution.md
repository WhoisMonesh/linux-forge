```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-nginx.yml
---
- name: Install & Start Nginx Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-nginx
      ansible.builtin.debug:
        msg: "Applying nginx"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/install-nginx.yml
```
