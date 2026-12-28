```bash
grep -n 'LEGACY_DRIFT_A080' /opt/ansible/group_vars/ntp_chrony.yml
sed -i 's|LEGACY_DRIFT_A080|role_name: ntp_chrony|g' /opt/ansible/group_vars/ntp_chrony.yml
cat /opt/ansible/group_vars/ntp_chrony.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/ntp_chrony.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
