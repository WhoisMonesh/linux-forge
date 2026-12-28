```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-map.socket
[Unit]
Description=Socket map
[Socket]
ListenStream=9459
[Install]
WantedBy=sockets.target
EOF
```
