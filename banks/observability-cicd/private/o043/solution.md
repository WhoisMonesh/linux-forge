```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/backup-logs.yml
pipeline:
  name: backup-logs
  source: /var/log/backup-logs.log
  sink: http://loki.internal:3100
EOF
```
