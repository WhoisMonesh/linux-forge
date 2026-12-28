```bash
grep -n 'LEGACY_DRIFT_A053' /opt/ansible/playbooks/configure-lvm.yml
sed -i 's|LEGACY_DRIFT_A053|lvcreate|g' /opt/ansible/playbooks/configure-lvm.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/configure-lvm.yml
cat /opt/ansible/playbooks/configure-lvm.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/configure-lvm.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A053`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
