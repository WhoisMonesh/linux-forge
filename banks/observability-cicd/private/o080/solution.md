```bash
grep -n 'alert_route_unassigned' /opt/sre/slos/pdf-render-slo.md
sed -i 's|alert_route_unassigned|99.0%|g' /opt/sre/slos/pdf-render-slo.md
cat /opt/sre/slos/pdf-render-slo.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/pdf-render-slo.md` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
