```bash
grep -n 'alert_route_unassigned' /opt/logging/ansible-runs.yml
sed -i 's|alert_route_unassigned|name: ansible-runs|g' /opt/logging/ansible-runs.yml
cat /opt/logging/ansible-runs.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/ansible-runs.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
