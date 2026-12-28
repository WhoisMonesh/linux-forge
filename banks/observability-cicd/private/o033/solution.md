```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/app-json.yml
pipeline:
  name: app-json
  source: /var/log/app-json.log
  sink: http://loki.internal:3100
EOF
```
