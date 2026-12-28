```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-adm.socket
[Unit]
Description=Socket adm
[Socket]
ListenStream=9401
[Install]
WantedBy=sockets.target
EOF
```
