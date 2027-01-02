```bash
grep -n 'alert_route_unassigned' /opt/logging/falco-alerts.yml
sed -i 's|alert_route_unassigned|name: falco-alerts|g' /opt/logging/falco-alerts.yml
cat /opt/logging/falco-alerts.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/falco-alerts.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
