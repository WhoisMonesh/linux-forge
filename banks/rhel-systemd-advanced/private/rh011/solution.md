```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-bill.socket
[Unit]
Description=Socket bill
[Socket]
ListenStream=9410
[Install]
WantedBy=sockets.target
EOF
```
