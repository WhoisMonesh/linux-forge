```bash
grep -n 'deprecated_alert_val' /opt/logging/grpc-access.yml
sed -i 's|deprecated_alert_val|name: grpc-access|g' /opt/logging/grpc-access.yml
cat /opt/logging/grpc-access.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/grpc-access.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
