```bash
grep -n 'LEGACY_DRIFT_A039' /opt/ansible/playbooks/install-rsync.yml
sed -i 's|LEGACY_DRIFT_A039|rsync|g' /opt/ansible/playbooks/install-rsync.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/install-rsync.yml
cat /opt/ansible/playbooks/install-rsync.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/install-rsync.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A039`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
