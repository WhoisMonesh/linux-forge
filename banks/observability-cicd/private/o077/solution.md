```bash
grep -n 'alert_route_unassigned' /opt/sre/slos/db-write-durability.md
sed -i 's|alert_route_unassigned|99.999%|g' /opt/sre/slos/db-write-durability.md
cat /opt/sre/slos/db-write-durability.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/db-write-durability.md` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
