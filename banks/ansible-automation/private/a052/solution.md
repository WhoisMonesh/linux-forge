```bash
grep -n 'deprecated_pkg' /opt/ansible/playbooks/configure-fstab.yml
sed -i 's|deprecated_pkg|mount|g' /opt/ansible/playbooks/configure-fstab.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/configure-fstab.yml
cat /opt/ansible/playbooks/configure-fstab.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/configure-fstab.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
