```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/redis-aof.yml
pipeline:
  name: redis-aof
  source: /var/log/redis-aof.log
  sink: http://loki.internal:3100
EOF
```
