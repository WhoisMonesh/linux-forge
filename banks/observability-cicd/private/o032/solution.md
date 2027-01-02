```bash
grep -n 'alert_route_unassigned' /opt/logging/k8s-audit.yml
sed -i 's|alert_route_unassigned|name: k8s-audit|g' /opt/logging/k8s-audit.yml
cat /opt/logging/k8s-audit.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/k8s-audit.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
