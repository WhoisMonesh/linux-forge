```bash
grep -n 'alert_route_unassigned' /opt/sre/slos/api-availability.md
sed -i 's|alert_route_unassigned|99.95%|g' /opt/sre/slos/api-availability.md
cat /opt/sre/slos/api-availability.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/api-availability.md` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
