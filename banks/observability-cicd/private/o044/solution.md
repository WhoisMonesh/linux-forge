```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/falco-alerts.yml
pipeline:
  name: falco-alerts
  source: /var/log/falco-alerts.log
  sink: http://loki.internal:3100
EOF
```
