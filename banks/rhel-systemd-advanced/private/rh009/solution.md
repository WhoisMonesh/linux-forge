```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-bak.socket
[Unit]
Description=Socket bak
[Socket]
ListenStream=9408
[Install]
WantedBy=sockets.target
EOF
```
