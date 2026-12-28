```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/nginx-access.yml
pipeline:
  name: nginx-access
  source: /var/log/nginx-access.log
  sink: http://loki.internal:3100
EOF
```
