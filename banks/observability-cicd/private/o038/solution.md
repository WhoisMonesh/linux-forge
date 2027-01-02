```bash
grep -n 'alert_route_unassigned' /opt/logging/cdn-edge.yml
sed -i 's|alert_route_unassigned|name: cdn-edge|g' /opt/logging/cdn-edge.yml
cat /opt/logging/cdn-edge.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/cdn-edge.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
