```bash
grep -n 'LEGACY_DRIFT_A033' /opt/ansible/playbooks/install-prom.yml
sed -i 's|LEGACY_DRIFT_A033|prometheus|g' /opt/ansible/playbooks/install-prom.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/install-prom.yml
cat /opt/ansible/playbooks/install-prom.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/install-prom.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A033`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
