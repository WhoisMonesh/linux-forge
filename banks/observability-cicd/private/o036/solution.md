```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/auth-events.yml
pipeline:
  name: auth-events
  source: /var/log/auth-events.log
  sink: http://loki.internal:3100
EOF
```
