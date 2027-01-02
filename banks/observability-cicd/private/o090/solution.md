```bash
grep -n 'alert_route_unassigned' /opt/sre/slos/change-fail-rate.md
sed -i 's|alert_route_unassigned|5%|g' /opt/sre/slos/change-fail-rate.md
cat /opt/sre/slos/change-fail-rate.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/change-fail-rate.md` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
