```bash
grep -n 'legacy_group_a018' /opt/ansible/inventories/edge-nyc/hosts.ini
sed -i 's|legacy_group_a018|[edge-nyc_web]|g' /opt/ansible/inventories/edge-nyc/hosts.ini
cat /opt/ansible/inventories/edge-nyc/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/edge-nyc/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a018`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
