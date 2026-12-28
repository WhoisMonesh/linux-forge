```bash
grep -n 'LEGACY_DRIFT_A029' /opt/ansible/playbooks/install-docker.yml
sed -i 's|LEGACY_DRIFT_A029|docker.io|g' /opt/ansible/playbooks/install-docker.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/install-docker.yml
cat /opt/ansible/playbooks/install-docker.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/install-docker.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A029`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
