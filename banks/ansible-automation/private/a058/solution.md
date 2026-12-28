```bash
grep -n 'LEGACY_DRIFT_A058' /opt/ansible/playbooks/disable-ipv6.yml
sed -i 's|LEGACY_DRIFT_A058|disable_ipv6|g' /opt/ansible/playbooks/disable-ipv6.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/disable-ipv6.yml
cat /opt/ansible/playbooks/disable-ipv6.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/disable-ipv6.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A058`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
