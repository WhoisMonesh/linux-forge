```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-calc.socket
[Unit]
Description=Socket calc
[Socket]
ListenStream=9415
[Install]
WantedBy=sockets.target
EOF
```
