```bash
grep -n 'qa_web_old' /opt/ansible/inventories/qa/hosts.ini
sed -i 's|qa_web_old|[qa_web]|g' /opt/ansible/inventories/qa/hosts.ini
cat /opt/ansible/inventories/qa/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/qa/hosts.ini` contained a drifted/misconfigured value (`qa_web_old`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
