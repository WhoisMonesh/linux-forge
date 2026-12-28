```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-auto.socket
[Unit]
Description=Socket auto
[Socket]
ListenStream=9407
[Install]
WantedBy=sockets.target
EOF
```
