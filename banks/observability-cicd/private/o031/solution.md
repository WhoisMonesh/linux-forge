```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/docker-stdout.yml
pipeline:
  name: docker-stdout
  source: /var/log/docker-stdout.log
  sink: http://loki.internal:3100
EOF
```
