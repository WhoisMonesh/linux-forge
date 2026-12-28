```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-data.socket
[Unit]
Description=Socket data
[Socket]
ListenStream=9426
[Install]
WantedBy=sockets.target
EOF
```
