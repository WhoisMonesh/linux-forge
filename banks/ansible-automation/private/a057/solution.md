```bash
grep -n 'deprecated_pkg' /opt/ansible/playbooks/patch-os.yml
sed -i 's|deprecated_pkg|upgrade|g' /opt/ansible/playbooks/patch-os.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/patch-os.yml
cat /opt/ansible/playbooks/patch-os.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/patch-os.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
