```bash
grep -n 'uat_web_old' /opt/ansible/inventories/uat/hosts.ini
sed -i 's|uat_web_old|[uat_web]|g' /opt/ansible/inventories/uat/hosts.ini
cat /opt/ansible/inventories/uat/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/uat/hosts.ini` contained a drifted/misconfigured value (`uat_web_old`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
