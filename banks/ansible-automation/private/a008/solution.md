```bash
grep -n 'sandbox_web_old' /opt/ansible/inventories/sandbox/hosts.ini
sed -i 's|sandbox_web_old|[sandbox_web]|g' /opt/ansible/inventories/sandbox/hosts.ini
cat /opt/ansible/inventories/sandbox/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/sandbox/hosts.ini` contained a drifted/misconfigured value (`sandbox_web_old`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
