```bash
grep -n 'LEGACY_DRIFT_A083' /opt/ansible/group_vars/lvm_storage.yml
sed -i 's|LEGACY_DRIFT_A083|role_name: lvm_storage|g' /opt/ansible/group_vars/lvm_storage.yml
cat /opt/ansible/group_vars/lvm_storage.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/lvm_storage.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A083`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
