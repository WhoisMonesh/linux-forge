```bash
grep -n 'alert_route_unassigned' /opt/logging/app-json.yml
sed -i 's|alert_route_unassigned|name: app-json|g' /opt/logging/app-json.yml
cat /opt/logging/app-json.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/app-json.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
