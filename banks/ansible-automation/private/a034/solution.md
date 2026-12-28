```bash
grep -n 'LEGACY_DRIFT_A034' /opt/ansible/playbooks/install-grafana.yml
sed -i 's|LEGACY_DRIFT_A034|grafana|g' /opt/ansible/playbooks/install-grafana.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/install-grafana.yml
cat /opt/ansible/playbooks/install-grafana.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/install-grafana.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A034`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
