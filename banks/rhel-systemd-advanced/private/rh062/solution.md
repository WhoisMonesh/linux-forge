```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-meta.socket
[Unit]
Description=Socket meta
[Socket]
ListenStream=9461
[Install]
WantedBy=sockets.target
EOF
```
