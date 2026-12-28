```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-mail.socket
[Unit]
Description=Socket mail
[Socket]
ListenStream=9458
[Install]
WantedBy=sockets.target
EOF
```
