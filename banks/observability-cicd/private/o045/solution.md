```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/ansible-runs.yml
pipeline:
  name: ansible-runs
  source: /var/log/ansible-runs.log
  sink: http://loki.internal:3100
EOF
```
