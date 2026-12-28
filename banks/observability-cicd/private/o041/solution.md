```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/worker-jobs.yml
pipeline:
  name: worker-jobs
  source: /var/log/worker-jobs.log
  sink: http://loki.internal:3100
EOF
```
