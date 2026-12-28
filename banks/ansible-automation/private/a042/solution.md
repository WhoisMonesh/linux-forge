```bash
grep -n 'LEGACY_DRIFT_A042' /opt/ansible/playbooks/install-jq.yml
sed -i 's|LEGACY_DRIFT_A042|jq|g' /opt/ansible/playbooks/install-jq.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/install-jq.yml
cat /opt/ansible/playbooks/install-jq.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/install-jq.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A042`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
