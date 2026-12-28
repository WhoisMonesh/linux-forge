```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-docs.socket
[Unit]
Description=Socket docs
[Socket]
ListenStream=9429
[Install]
WantedBy=sockets.target
EOF
```
