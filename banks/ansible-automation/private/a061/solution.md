```bash
grep -n 'LEGACY_DRIFT_A061' /opt/ansible/group_vars/nginx_vhost.yml
sed -i 's|LEGACY_DRIFT_A061|role_name: nginx_vhost|g' /opt/ansible/group_vars/nginx_vhost.yml
cat /opt/ansible/group_vars/nginx_vhost.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/nginx_vhost.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A061`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
