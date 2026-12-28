```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-alert.socket
[Unit]
Description=Socket alert
[Socket]
ListenStream=9402
[Install]
WantedBy=sockets.target
EOF
```
