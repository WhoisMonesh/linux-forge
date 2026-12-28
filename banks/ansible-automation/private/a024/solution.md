```bash
grep -n 'legacy_group_a024' /opt/ansible/inventories/edge-sao/hosts.ini
sed -i 's|legacy_group_a024|[edge-sao_web]|g' /opt/ansible/inventories/edge-sao/hosts.ini
cat /opt/ansible/inventories/edge-sao/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/edge-sao/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a024`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
