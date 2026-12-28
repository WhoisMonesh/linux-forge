```bash
grep -n 'legacy_group_a002' /opt/ansible/inventories/qa/hosts.ini
sed -i 's|legacy_group_a002|[qa_web]|g' /opt/ansible/inventories/qa/hosts.ini
cat /opt/ansible/inventories/qa/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/qa/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a002`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
