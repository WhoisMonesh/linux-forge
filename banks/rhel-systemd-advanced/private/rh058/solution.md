```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-log.socket
[Unit]
Description=Socket log
[Socket]
ListenStream=9457
[Install]
WantedBy=sockets.target
EOF
```
