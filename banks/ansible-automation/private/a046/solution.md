```bash
grep -n 'LEGACY_DRIFT_A046' /opt/ansible/playbooks/configure-ntp.yml
sed -i 's|LEGACY_DRIFT_A046|chrony|g' /opt/ansible/playbooks/configure-ntp.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/configure-ntp.yml
cat /opt/ansible/playbooks/configure-ntp.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/configure-ntp.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A046`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
