```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-boot.socket
[Unit]
Description=Socket boot
[Socket]
ListenStream=9412
[Install]
WantedBy=sockets.target
EOF
```
