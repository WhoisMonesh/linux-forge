```bash
grep -n 'LEGACY_DRIFT_A036' /opt/ansible/playbooks/install-fail2ban.yml
sed -i 's|LEGACY_DRIFT_A036|fail2ban|g' /opt/ansible/playbooks/install-fail2ban.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/install-fail2ban.yml
cat /opt/ansible/playbooks/install-fail2ban.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/install-fail2ban.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A036`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
