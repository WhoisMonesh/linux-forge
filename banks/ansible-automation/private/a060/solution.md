```bash
grep -n 'deprecated_pkg' /opt/ansible/playbooks/setup-swap.yml
sed -i 's|deprecated_pkg|mkswap|g' /opt/ansible/playbooks/setup-swap.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/setup-swap.yml
cat /opt/ansible/playbooks/setup-swap.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/setup-swap.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
