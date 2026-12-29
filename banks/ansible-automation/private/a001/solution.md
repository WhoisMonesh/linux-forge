```bash
grep -n 'dev_web_old' /opt/ansible/inventories/dev/hosts.ini
sed -i 's|dev_web_old|[dev_web]|g' /opt/ansible/inventories/dev/hosts.ini
cat /opt/ansible/inventories/dev/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/dev/hosts.ini` contained a drifted/misconfigured value (`dev_web_old`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
