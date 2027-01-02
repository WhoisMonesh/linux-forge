```bash
grep -n 'alert_route_unassigned' /opt/logging/worker-jobs.yml
sed -i 's|alert_route_unassigned|name: worker-jobs|g' /opt/logging/worker-jobs.yml
cat /opt/logging/worker-jobs.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/worker-jobs.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
