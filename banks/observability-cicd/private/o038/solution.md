```bash
grep -n 'deprecated_alert_val' /opt/logging/cdn-edge.yml
sed -i 's|deprecated_alert_val|name: cdn-edge|g' /opt/logging/cdn-edge.yml
cat /opt/logging/cdn-edge.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/cdn-edge.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
