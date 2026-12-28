```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-cms.socket
[Unit]
Description=Socket cms
[Socket]
ListenStream=9422
[Install]
WantedBy=sockets.target
EOF
```
