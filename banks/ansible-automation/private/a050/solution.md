```bash
grep -n 'deprecated_pkg' /opt/ansible/playbooks/configure-sudoers.yml
sed -i 's|deprecated_pkg|sudoers.d|g' /opt/ansible/playbooks/configure-sudoers.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/configure-sudoers.yml
cat /opt/ansible/playbooks/configure-sudoers.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/configure-sudoers.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
