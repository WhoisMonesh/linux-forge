```bash
grep -n 'deprecated_pkg' /opt/ansible/playbooks/harden-sysctl.yml
sed -i 's|deprecated_pkg|sysctl|g' /opt/ansible/playbooks/harden-sysctl.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/harden-sysctl.yml
cat /opt/ansible/playbooks/harden-sysctl.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/harden-sysctl.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
