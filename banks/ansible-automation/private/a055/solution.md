```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/deploy-tls.yml
---
- name: Deploy TLS Cert & Key Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute deploy-tls
      ansible.builtin.debug:
        msg: "Applying openssl"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/deploy-tls.yml
```
