```bash
grep -n 'LEGACY_DRIFT_A045' /opt/ansible/playbooks/create-deploy-user.yml
sed -i 's|LEGACY_DRIFT_A045|deployer|g' /opt/ansible/playbooks/create-deploy-user.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/create-deploy-user.yml
cat /opt/ansible/playbooks/create-deploy-user.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/create-deploy-user.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A045`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
