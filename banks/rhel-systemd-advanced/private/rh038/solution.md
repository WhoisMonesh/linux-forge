```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-flag.socket
[Unit]
Description=Socket flag
[Socket]
ListenStream=9437
[Install]
WantedBy=sockets.target
EOF
```
