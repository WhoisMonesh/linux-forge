```bash
grep -n 'LEGACY_DRIFT_A054' /opt/ansible/playbooks/deploy-webapp.yml
sed -i 's|LEGACY_DRIFT_A054|git|g' /opt/ansible/playbooks/deploy-webapp.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/deploy-webapp.yml
cat /opt/ansible/playbooks/deploy-webapp.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/deploy-webapp.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A054`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
