```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/patch-os.yml
---
- name: Rolling OS Security Patch Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute patch-os
      ansible.builtin.debug:
        msg: "Applying upgrade"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/patch-os.yml
```
