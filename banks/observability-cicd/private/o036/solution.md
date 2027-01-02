```bash
grep -n 'alert_route_unassigned' /opt/logging/auth-events.yml
sed -i 's|alert_route_unassigned|name: auth-events|g' /opt/logging/auth-events.yml
cat /opt/logging/auth-events.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/auth-events.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
