```bash
grep -n 'LEGACY_DRIFT_A051' /opt/ansible/playbooks/configure-hosts.yml
sed -i 's|LEGACY_DRIFT_A051|/etc/hosts|g' /opt/ansible/playbooks/configure-hosts.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/configure-hosts.yml
cat /opt/ansible/playbooks/configure-hosts.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/configure-hosts.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A051`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
