```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-geo.socket
[Unit]
Description=Socket geo
[Socket]
ListenStream=9441
[Install]
WantedBy=sockets.target
EOF
```
