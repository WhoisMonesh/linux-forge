```bash
grep -n 'LEGACY_DRIFT_A059' /opt/ansible/playbooks/set-timezone.yml
sed -i 's|LEGACY_DRIFT_A059|UTC|g' /opt/ansible/playbooks/set-timezone.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/set-timezone.yml
cat /opt/ansible/playbooks/set-timezone.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/set-timezone.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A059`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
