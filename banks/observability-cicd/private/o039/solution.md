```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/api-gateway.yml
pipeline:
  name: api-gateway
  source: /var/log/api-gateway.log
  sink: http://loki.internal:3100
EOF
```
