```bash
grep -n 'preprod_web_old' /opt/ansible/inventories/preprod/hosts.ini
sed -i 's|preprod_web_old|[preprod_web]|g' /opt/ansible/inventories/preprod/hosts.ini
cat /opt/ansible/inventories/preprod/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/preprod/hosts.ini` contained a drifted/misconfigured value (`preprod_web_old`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
