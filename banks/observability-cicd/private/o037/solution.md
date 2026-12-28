```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/waf-blocks.yml
pipeline:
  name: waf-blocks
  source: /var/log/waf-blocks.log
  sink: http://loki.internal:3100
EOF
```
