```bash
grep -n 'canary_web_old' /opt/ansible/inventories/canary/hosts.ini
sed -i 's|canary_web_old|[canary_web]|g' /opt/ansible/inventories/canary/hosts.ini
cat /opt/ansible/inventories/canary/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/canary/hosts.ini` contained a drifted/misconfigured value (`canary_web_old`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
