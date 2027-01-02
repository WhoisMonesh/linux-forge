```bash
grep -n 'alert_route_unassigned' /opt/sre/slos/backup-rpo.md
sed -i 's|alert_route_unassigned|5m|g' /opt/sre/slos/backup-rpo.md
cat /opt/sre/slos/backup-rpo.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/backup-rpo.md` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
