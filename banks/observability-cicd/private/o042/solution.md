```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/cron-runs.yml
pipeline:
  name: cron-runs
  source: /var/log/cron-runs.log
  sink: http://loki.internal:3100
EOF
```
