```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-hr.socket
[Unit]
Description=Socket hr
[Socket]
ListenStream=9448
[Install]
WantedBy=sockets.target
EOF
```
