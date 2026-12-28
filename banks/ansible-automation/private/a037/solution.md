```bash
grep -n 'LEGACY_DRIFT_A037' /opt/ansible/playbooks/install-ufw.yml
sed -i 's|LEGACY_DRIFT_A037|ufw|g' /opt/ansible/playbooks/install-ufw.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/install-ufw.yml
cat /opt/ansible/playbooks/install-ufw.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/install-ufw.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A037`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
