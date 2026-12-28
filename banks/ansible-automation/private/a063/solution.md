```bash
grep -n 'LEGACY_DRIFT_A063' /opt/ansible/group_vars/postgres_ha.yml
sed -i 's|LEGACY_DRIFT_A063|role_name: postgres_ha|g' /opt/ansible/group_vars/postgres_ha.yml
cat /opt/ansible/group_vars/postgres_ha.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/postgres_ha.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A063`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
