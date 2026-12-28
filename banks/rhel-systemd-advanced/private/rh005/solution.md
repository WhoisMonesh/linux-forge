```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-app.socket
[Unit]
Description=Socket app
[Socket]
ListenStream=9404
[Install]
WantedBy=sockets.target
EOF
```
