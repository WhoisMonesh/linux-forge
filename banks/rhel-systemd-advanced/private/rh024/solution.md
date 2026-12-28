```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-core.socket
[Unit]
Description=Socket core
[Socket]
ListenStream=9423
[Install]
WantedBy=sockets.target
EOF
```
