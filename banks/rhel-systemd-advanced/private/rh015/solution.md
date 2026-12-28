```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-cache.socket
[Unit]
Description=Socket cache
[Socket]
ListenStream=9414
[Install]
WantedBy=sockets.target
EOF
```
