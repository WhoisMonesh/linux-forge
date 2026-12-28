```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-fin.socket
[Unit]
Description=Socket fin
[Socket]
ListenStream=9436
[Install]
WantedBy=sockets.target
EOF
```
