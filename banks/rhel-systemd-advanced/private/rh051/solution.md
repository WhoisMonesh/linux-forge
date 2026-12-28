```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-idx.socket
[Unit]
Description=Socket idx
[Socket]
ListenStream=9450
[Install]
WantedBy=sockets.target
EOF
```
