```bash
grep -n 'alert_route_unassigned' /opt/logging/api-gateway.yml
sed -i 's|alert_route_unassigned|name: api-gateway|g' /opt/logging/api-gateway.yml
cat /opt/logging/api-gateway.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/api-gateway.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
