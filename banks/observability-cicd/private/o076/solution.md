```bash
grep -n 'alert_route_unassigned' /opt/sre/slos/search-latency-p99.md
sed -i 's|alert_route_unassigned|300ms|g' /opt/sre/slos/search-latency-p99.md
cat /opt/sre/slos/search-latency-p99.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/search-latency-p99.md` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
