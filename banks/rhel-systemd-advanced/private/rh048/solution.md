```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-hook.socket
[Unit]
Description=Socket hook
[Socket]
ListenStream=9447
[Install]
WantedBy=sockets.target
EOF
```
