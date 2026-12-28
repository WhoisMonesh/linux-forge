```bash
grep -n 'LEGACY_DRIFT_A030' /opt/ansible/playbooks/install-postgres.yml
sed -i 's|LEGACY_DRIFT_A030|postgresql|g' /opt/ansible/playbooks/install-postgres.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/install-postgres.yml
cat /opt/ansible/playbooks/install-postgres.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/install-postgres.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A030`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
