```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/postgres-slow.yml
pipeline:
  name: postgres-slow
  source: /var/log/postgres-slow.log
  sink: http://loki.internal:3100
EOF
```
