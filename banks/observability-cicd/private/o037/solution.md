```bash
grep -n 'alert_route_unassigned' /opt/logging/waf-blocks.yml
sed -i 's|alert_route_unassigned|name: waf-blocks|g' /opt/logging/waf-blocks.yml
cat /opt/logging/waf-blocks.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/waf-blocks.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
