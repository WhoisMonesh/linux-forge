```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-chat.socket
[Unit]
Description=Socket chat
[Socket]
ListenStream=9419
[Install]
WantedBy=sockets.target
EOF
```
