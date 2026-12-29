```bash
grep -n 'deprecated_pkg' /opt/ansible/playbooks/set-timezone.yml
sed -i 's|deprecated_pkg|UTC|g' /opt/ansible/playbooks/set-timezone.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/set-timezone.yml
cat /opt/ansible/playbooks/set-timezone.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/set-timezone.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
