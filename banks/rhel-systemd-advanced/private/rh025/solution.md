```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-crm.socket
[Unit]
Description=Socket crm
[Socket]
ListenStream=9424
[Install]
WantedBy=sockets.target
EOF
```
