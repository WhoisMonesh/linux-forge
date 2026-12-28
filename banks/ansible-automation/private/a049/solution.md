```bash
grep -n 'LEGACY_DRIFT_A049' /opt/ansible/playbooks/configure-cron.yml
sed -i 's|LEGACY_DRIFT_A049|cron|g' /opt/ansible/playbooks/configure-cron.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/configure-cron.yml
cat /opt/ansible/playbooks/configure-cron.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/configure-cron.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A049`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
