```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-cron.socket
[Unit]
Description=Socket cron
[Socket]
ListenStream=9425
[Install]
WantedBy=sockets.target
EOF
```
