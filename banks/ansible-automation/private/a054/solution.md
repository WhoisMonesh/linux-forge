```bash
grep -n 'deprecated_pkg' /opt/ansible/playbooks/deploy-webapp.yml
sed -i 's|deprecated_pkg|git|g' /opt/ansible/playbooks/deploy-webapp.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/deploy-webapp.yml
cat /opt/ansible/playbooks/deploy-webapp.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/deploy-webapp.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
