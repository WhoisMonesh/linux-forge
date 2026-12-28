```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-kiosk.socket
[Unit]
Description=Socket kiosk
[Socket]
ListenStream=9456
[Install]
WantedBy=sockets.target
EOF
```
