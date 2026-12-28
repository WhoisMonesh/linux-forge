```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-evt.socket
[Unit]
Description=Socket evt
[Socket]
ListenStream=9432
[Install]
WantedBy=sockets.target
EOF
```
