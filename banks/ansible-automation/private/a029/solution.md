```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-docker.yml
---
- name: Install Docker Engine Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-docker
      ansible.builtin.debug:
        msg: "Applying docker.io"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/install-docker.yml
```
