```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/kernel-dmesg.yml
pipeline:
  name: kernel-dmesg
  source: /var/log/kernel-dmesg.log
  sink: http://loki.internal:3100
EOF
```
