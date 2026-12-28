```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-bus.socket
[Unit]
Description=Socket bus
[Socket]
ListenStream=9413
[Install]
WantedBy=sockets.target
EOF
```
