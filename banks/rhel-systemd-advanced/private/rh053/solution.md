```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-ing.socket
[Unit]
Description=Socket ing
[Socket]
ListenStream=9452
[Install]
WantedBy=sockets.target
EOF
```
