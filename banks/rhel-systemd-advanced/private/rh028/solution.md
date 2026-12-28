```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-db.socket
[Unit]
Description=Socket db
[Socket]
ListenStream=9427
[Install]
WantedBy=sockets.target
EOF
```
