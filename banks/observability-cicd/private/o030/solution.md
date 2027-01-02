```bash
grep -n 'alert_route_unassigned' /opt/logging/redis-aof.yml
sed -i 's|alert_route_unassigned|name: redis-aof|g' /opt/logging/redis-aof.yml
cat /opt/logging/redis-aof.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/redis-aof.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
