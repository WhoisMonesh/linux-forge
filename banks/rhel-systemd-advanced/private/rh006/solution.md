```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-arch.socket
[Unit]
Description=Socket arch
[Socket]
ListenStream=9405
[Install]
WantedBy=sockets.target
EOF
```
