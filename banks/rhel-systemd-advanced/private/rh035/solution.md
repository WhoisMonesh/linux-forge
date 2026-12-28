```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-fed.socket
[Unit]
Description=Socket fed
[Socket]
ListenStream=9434
[Install]
WantedBy=sockets.target
EOF
```
