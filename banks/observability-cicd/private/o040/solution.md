```bash
grep -n 'alert_route_unassigned' /opt/logging/grpc-access.yml
sed -i 's|alert_route_unassigned|name: grpc-access|g' /opt/logging/grpc-access.yml
cat /opt/logging/grpc-access.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/grpc-access.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
