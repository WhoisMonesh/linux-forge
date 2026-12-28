```bash
grep -n 'LEGACY_DRIFT_A048' /opt/ansible/playbooks/configure-auditd.yml
sed -i 's|LEGACY_DRIFT_A048|auditd|g' /opt/ansible/playbooks/configure-auditd.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/configure-auditd.yml
cat /opt/ansible/playbooks/configure-auditd.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/configure-auditd.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A048`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
