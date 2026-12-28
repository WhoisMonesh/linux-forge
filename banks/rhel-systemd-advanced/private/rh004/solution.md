```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-api.socket
[Unit]
Description=Socket api
[Socket]
ListenStream=9403
[Install]
WantedBy=sockets.target
EOF
```
