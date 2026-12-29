```bash
grep -n 'prod_web_old' /opt/ansible/inventories/prod/hosts.ini
sed -i 's|prod_web_old|[prod_web]|g' /opt/ansible/inventories/prod/hosts.ini
cat /opt/ansible/inventories/prod/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/prod/hosts.ini` contained a drifted/misconfigured value (`prod_web_old`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
