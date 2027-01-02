```bash
grep -n 'alert_route_unassigned' /opt/logging/cron-runs.yml
sed -i 's|alert_route_unassigned|name: cron-runs|g' /opt/logging/cron-runs.yml
cat /opt/logging/cron-runs.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/cron-runs.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
