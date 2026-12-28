```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-grafana.yml
---
- name: Deploy Grafana Dashboard Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-grafana
      ansible.builtin.debug:
        msg: "Applying grafana"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/install-grafana.yml
```
