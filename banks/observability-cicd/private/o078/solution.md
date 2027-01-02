```bash
grep -n 'alert_route_unassigned' /opt/sre/slos/webhook-delivery.md
sed -i 's|alert_route_unassigned|99.9%|g' /opt/sre/slos/webhook-delivery.md
cat /opt/sre/slos/webhook-delivery.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/webhook-delivery.md` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
