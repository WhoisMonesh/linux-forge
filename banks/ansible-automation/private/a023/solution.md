```bash
grep -n 'legacy_group_a023' /opt/ansible/inventories/edge-syd/hosts.ini
sed -i 's|legacy_group_a023|[edge-syd_web]|g' /opt/ansible/inventories/edge-syd/hosts.ini
cat /opt/ansible/inventories/edge-syd/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/edge-syd/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a023`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
