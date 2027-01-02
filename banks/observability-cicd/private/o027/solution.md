```bash
grep -n 'alert_route_unassigned' /opt/logging/systemd-journal.yml
sed -i 's|alert_route_unassigned|name: systemd-journal|g' /opt/logging/systemd-journal.yml
cat /opt/logging/systemd-journal.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/systemd-journal.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
