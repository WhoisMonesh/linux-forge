```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-inv.socket
[Unit]
Description=Socket inv
[Socket]
ListenStream=9453
[Install]
WantedBy=sockets.target
EOF
```
