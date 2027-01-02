```bash
grep -n 'alert_route_unassigned' /opt/logging/backup-logs.yml
sed -i 's|alert_route_unassigned|name: backup-logs|g' /opt/logging/backup-logs.yml
cat /opt/logging/backup-logs.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/backup-logs.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
