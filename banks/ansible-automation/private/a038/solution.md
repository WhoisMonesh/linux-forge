```bash
grep -n 'LEGACY_DRIFT_A038' /opt/ansible/playbooks/install-certbot.yml
sed -i 's|LEGACY_DRIFT_A038|certbot|g' /opt/ansible/playbooks/install-certbot.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/install-certbot.yml
cat /opt/ansible/playbooks/install-certbot.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/install-certbot.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A038`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
