```bash
grep -n 'LEGACY_DRIFT_A050' /opt/ansible/playbooks/configure-sudoers.yml
sed -i 's|LEGACY_DRIFT_A050|sudoers.d|g' /opt/ansible/playbooks/configure-sudoers.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/configure-sudoers.yml
cat /opt/ansible/playbooks/configure-sudoers.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/configure-sudoers.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A050`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
