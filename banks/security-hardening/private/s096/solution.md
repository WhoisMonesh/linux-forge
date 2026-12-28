```bash
mkdir -p /etc/ssh/sshd_config.d
cat <<'EOF' > /etc/ssh/sshd_config.d/02-idle.conf
ClientAliveInterval 300
EOF
```
