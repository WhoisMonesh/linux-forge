```bash
grep -n 'alert_route_unassigned' /opt/logging/postgres-slow.yml
sed -i 's|alert_route_unassigned|name: postgres-slow|g' /opt/logging/postgres-slow.yml
cat /opt/logging/postgres-slow.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/postgres-slow.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
