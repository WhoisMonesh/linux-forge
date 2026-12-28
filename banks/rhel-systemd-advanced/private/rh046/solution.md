```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-gw.socket
[Unit]
Description=Socket gw
[Socket]
ListenStream=9445
[Install]
WantedBy=sockets.target
EOF
```
