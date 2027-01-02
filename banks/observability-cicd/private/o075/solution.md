```bash
grep -n 'alert_route_unassigned' /opt/sre/slos/auth-latency-p95.md
sed -i 's|alert_route_unassigned|150ms|g' /opt/sre/slos/auth-latency-p95.md
cat /opt/sre/slos/auth-latency-p95.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/auth-latency-p95.md` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
