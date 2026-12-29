```bash
grep -n 'deprecated_pkg' /opt/ansible/group_vars/git_deploy.yml
sed -i 's|deprecated_pkg|role_name: git_deploy|g' /opt/ansible/group_vars/git_deploy.yml
cat /opt/ansible/group_vars/git_deploy.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/git_deploy.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
