```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/checkout-trace.yml
pipeline:
  name: checkout-trace
  source: /var/log/checkout-trace.log
  sink: http://loki.internal:3100
EOF
```
