```bash
grep -n 'LEGACY_DRIFT_A035' /opt/ansible/playbooks/install-loki.yml
sed -i 's|LEGACY_DRIFT_A035|loki|g' /opt/ansible/playbooks/install-loki.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/install-loki.yml
cat /opt/ansible/playbooks/install-loki.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/install-loki.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A035`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
