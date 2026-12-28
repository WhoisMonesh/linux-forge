```bash
grep -n 'LEGACY_DRIFT_A062' /opt/ansible/group_vars/docker_app.yml
sed -i 's|LEGACY_DRIFT_A062|role_name: docker_app|g' /opt/ansible/group_vars/docker_app.yml
cat /opt/ansible/group_vars/docker_app.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/docker_app.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A062`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
