```bash
grep -n 'legacy_pkg' /opt/ansible/group_vars/lvm_storage.yml
sed -i 's|legacy_pkg|role_name: lvm_storage|g' /opt/ansible/group_vars/lvm_storage.yml
cat /opt/ansible/group_vars/lvm_storage.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/lvm_storage.yml` contained a drifted/misconfigured value (`legacy_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
