```bash
grep -n 'stage_web_old' /opt/ansible/inventories/stage/hosts.ini
sed -i 's|stage_web_old|[stage_web]|g' /opt/ansible/inventories/stage/hosts.ini
cat /opt/ansible/inventories/stage/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/stage/hosts.ini` contained a drifted/misconfigured value (`stage_web_old`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
