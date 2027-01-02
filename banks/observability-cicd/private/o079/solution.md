```bash
grep -n 'alert_route_unassigned' /opt/sre/slos/email-dispatch.md
sed -i 's|alert_route_unassigned|99.5%|g' /opt/sre/slos/email-dispatch.md
cat /opt/sre/slos/email-dispatch.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/email-dispatch.md` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
