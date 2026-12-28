```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/sshd-auth.yml
pipeline:
  name: sshd-auth
  source: /var/log/sshd-auth.log
  sink: http://loki.internal:3100
EOF
```
