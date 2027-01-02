```bash
grep -n 'alert_route_unassigned' /opt/logging/checkout-trace.yml
sed -i 's|alert_route_unassigned|name: checkout-trace|g' /opt/logging/checkout-trace.yml
cat /opt/logging/checkout-trace.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/checkout-trace.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
