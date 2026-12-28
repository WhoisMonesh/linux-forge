```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-file.socket
[Unit]
Description=Socket file
[Socket]
ListenStream=9435
[Install]
WantedBy=sockets.target
EOF
```
