```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/systemd-journal.yml
pipeline:
  name: systemd-journal
  source: /var/log/systemd-journal.log
  sink: http://loki.internal:3100
EOF
```
