```bash
grep -n 'LEGACY_DRIFT_A040' /opt/ansible/playbooks/install-htop.yml
sed -i 's|LEGACY_DRIFT_A040|htop|g' /opt/ansible/playbooks/install-htop.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/install-htop.yml
cat /opt/ansible/playbooks/install-htop.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/install-htop.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A040`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
