```bash
grep -n 'legacy_pkg' /opt/ansible/playbooks/create-deploy-user.yml
sed -i 's|legacy_pkg|deployer|g' /opt/ansible/playbooks/create-deploy-user.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/create-deploy-user.yml
cat /opt/ansible/playbooks/create-deploy-user.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/create-deploy-user.yml` contained a drifted/misconfigured value (`legacy_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
