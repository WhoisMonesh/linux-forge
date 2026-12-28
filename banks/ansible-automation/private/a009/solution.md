```bash
grep -n 'legacy_group_a009' /opt/ansible/inventories/perf/hosts.ini
sed -i 's|legacy_group_a009|[perf_web]|g' /opt/ansible/inventories/perf/hosts.ini
cat /opt/ansible/inventories/perf/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/perf/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a009`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
