```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-loki.yml
---
- name: Deploy Loki Log Aggregator Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-loki
      ansible.builtin.debug:
        msg: "Applying loki"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/install-loki.yml
```
