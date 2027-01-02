```bash
grep -n 'alert_route_unassigned' /opt/sre/slos/backup-rto.md
sed -i 's|alert_route_unassigned|30m|g' /opt/sre/slos/backup-rto.md
cat /opt/sre/slos/backup-rto.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/backup-rto.md` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
