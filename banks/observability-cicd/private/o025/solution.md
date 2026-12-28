```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/nginx-error.yml
pipeline:
  name: nginx-error
  source: /var/log/nginx-error.log
  sink: http://loki.internal:3100
EOF
```
