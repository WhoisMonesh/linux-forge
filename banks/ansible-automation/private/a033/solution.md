```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-prom.yml
---
- name: Deploy Prometheus Server Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-prom
      ansible.builtin.debug:
        msg: "Applying prometheus"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/install-prom.yml
```
