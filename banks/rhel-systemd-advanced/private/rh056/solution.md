```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-key.socket
[Unit]
Description=Socket key
[Socket]
ListenStream=9455
[Install]
WantedBy=sockets.target
EOF
```
