```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/grpc-access.yml
pipeline:
  name: grpc-access
  source: /var/log/grpc-access.log
  sink: http://loki.internal:3100
EOF
```
