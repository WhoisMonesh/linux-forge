```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-certbot.yml
---
- name: Automate Certbot TLS Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-certbot
      ansible.builtin.debug:
        msg: "Applying certbot"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/install-certbot.yml
```
