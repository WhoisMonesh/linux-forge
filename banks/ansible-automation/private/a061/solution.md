```bash
grep -n 'deprecated_pkg' /opt/ansible/group_vars/nginx_vhost.yml
sed -i 's|deprecated_pkg|role_name: nginx_vhost|g' /opt/ansible/group_vars/nginx_vhost.yml
cat /opt/ansible/group_vars/nginx_vhost.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/nginx_vhost.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
