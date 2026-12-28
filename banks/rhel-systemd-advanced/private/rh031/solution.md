```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-edge.socket
[Unit]
Description=Socket edge
[Socket]
ListenStream=9430
[Install]
WantedBy=sockets.target
EOF
```
