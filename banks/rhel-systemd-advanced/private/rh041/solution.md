```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-fw.socket
[Unit]
Description=Socket fw
[Socket]
ListenStream=9440
[Install]
WantedBy=sockets.target
EOF
```
