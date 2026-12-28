```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-auth.socket
[Unit]
Description=Socket auth
[Socket]
ListenStream=9406
[Install]
WantedBy=sockets.target
EOF
```
