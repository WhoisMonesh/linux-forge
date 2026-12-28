```bash
grep -n 'LEGACY_DRIFT_A055' /opt/ansible/playbooks/deploy-tls.yml
sed -i 's|LEGACY_DRIFT_A055|openssl|g' /opt/ansible/playbooks/deploy-tls.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/deploy-tls.yml
cat /opt/ansible/playbooks/deploy-tls.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/deploy-tls.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A055`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
