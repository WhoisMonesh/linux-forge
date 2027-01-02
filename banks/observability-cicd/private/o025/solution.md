```bash
grep -n 'alert_route_unassigned' /opt/logging/nginx-error.yml
sed -i 's|alert_route_unassigned|name: nginx-error|g' /opt/logging/nginx-error.yml
cat /opt/logging/nginx-error.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/nginx-error.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
