```bash
grep -n 'alert_route_unassigned' /opt/sre/slos/tls-renewal-lead.md
sed -i 's|alert_route_unassigned|30d|g' /opt/sre/slos/tls-renewal-lead.md
cat /opt/sre/slos/tls-renewal-lead.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/tls-renewal-lead.md` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
