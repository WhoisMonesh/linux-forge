```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/billing-trace.yml
pipeline:
  name: billing-trace
  source: /var/log/billing-trace.log
  sink: http://loki.internal:3100
EOF
```
