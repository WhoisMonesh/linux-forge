```bash
grep -n 'perf_web_old' /opt/ansible/inventories/perf/hosts.ini
sed -i 's|perf_web_old|[perf_web]|g' /opt/ansible/inventories/perf/hosts.ini
cat /opt/ansible/inventories/perf/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/perf/hosts.ini` contained a drifted/misconfigured value (`perf_web_old`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
