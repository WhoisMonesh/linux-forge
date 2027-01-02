```bash
grep -n 'alert_route_unassigned' /opt/sre/slos/cdn-cache-hit.md
sed -i 's|alert_route_unassigned|95%|g' /opt/sre/slos/cdn-cache-hit.md
cat /opt/sre/slos/cdn-cache-hit.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/cdn-cache-hit.md` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
