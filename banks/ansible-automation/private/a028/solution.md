```bash
grep -n 'LEGACY_DRIFT_A028' /opt/ansible/playbooks/install-nginx.yml
sed -i 's|LEGACY_DRIFT_A028|nginx|g' /opt/ansible/playbooks/install-nginx.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/install-nginx.yml
cat /opt/ansible/playbooks/install-nginx.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/install-nginx.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A028`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
