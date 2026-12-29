```bash
grep -n 'deprecated_alert_val' /opt/logging/docker-stdout.yml
sed -i 's|deprecated_alert_val|name: docker-stdout|g' /opt/logging/docker-stdout.yml
cat /opt/logging/docker-stdout.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/docker-stdout.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
