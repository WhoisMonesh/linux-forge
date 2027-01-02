```bash
grep -n 'alert_route_unassigned' /opt/logging/docker-stdout.yml
sed -i 's|alert_route_unassigned|name: docker-stdout|g' /opt/logging/docker-stdout.yml
cat /opt/logging/docker-stdout.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/docker-stdout.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
