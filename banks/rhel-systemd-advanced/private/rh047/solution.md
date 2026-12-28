```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-ha.socket
[Unit]
Description=Socket ha
[Socket]
ListenStream=9446
[Install]
WantedBy=sockets.target
EOF
```
