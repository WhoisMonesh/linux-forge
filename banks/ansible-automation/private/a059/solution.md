```bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/set-timezone.yml
---
- name: Standardize UTC Timezone Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute set-timezone
      ansible.builtin.debug:
        msg: "Applying UTC"
EOF
ansible-playbook --syntax-check /opt/ansible/playbooks/set-timezone.yml
```
