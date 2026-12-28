```bash
grep -n 'LEGACY_DRIFT_A047' /opt/ansible/playbooks/configure-logrotate.yml
sed -i 's|LEGACY_DRIFT_A047|logrotate|g' /opt/ansible/playbooks/configure-logrotate.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/configure-logrotate.yml
cat /opt/ansible/playbooks/configure-logrotate.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/configure-logrotate.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A047`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
