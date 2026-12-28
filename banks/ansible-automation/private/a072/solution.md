```bash
grep -n 'LEGACY_DRIFT_A072' /opt/ansible/group_vars/auditd_cis.yml
sed -i 's|LEGACY_DRIFT_A072|role_name: auditd_cis|g' /opt/ansible/group_vars/auditd_cis.yml
cat /opt/ansible/group_vars/auditd_cis.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/auditd_cis.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
