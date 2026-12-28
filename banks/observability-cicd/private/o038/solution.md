```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/cdn-edge.yml
pipeline:
  name: cdn-edge
  source: /var/log/cdn-edge.log
  sink: http://loki.internal:3100
EOF
```
