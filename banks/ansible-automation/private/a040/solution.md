```bash
grep -n 'deprecated_pkg' /opt/ansible/playbooks/install-htop.yml
sed -i 's|deprecated_pkg|htop|g' /opt/ansible/playbooks/install-htop.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/install-htop.yml
cat /opt/ansible/playbooks/install-htop.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/install-htop.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
