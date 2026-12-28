```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-jq.yml
---
- name: Install JQ JSON CLI Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-jq
      ansible.builtin.debug:
        msg: "Applying jq"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/install-jq.yml
```
