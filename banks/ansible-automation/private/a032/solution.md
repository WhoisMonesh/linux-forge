```bash
grep -n 'LEGACY_DRIFT_A032' /opt/ansible/playbooks/install-node-exp.yml
sed -i 's|LEGACY_DRIFT_A032|node_exporter|g' /opt/ansible/playbooks/install-node-exp.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/install-node-exp.yml
cat /opt/ansible/playbooks/install-node-exp.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/install-node-exp.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A032`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
