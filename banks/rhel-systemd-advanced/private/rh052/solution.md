```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-img.socket
[Unit]
Description=Socket img
[Socket]
ListenStream=9451
[Install]
WantedBy=sockets.target
EOF
```
