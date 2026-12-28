```bash
grep -n 'legacy_group_a010' /opt/ansible/inventories/canary/hosts.ini
sed -i 's|legacy_group_a010|[canary_web]|g' /opt/ansible/inventories/canary/hosts.ini
cat /opt/ansible/inventories/canary/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/canary/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a010`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
