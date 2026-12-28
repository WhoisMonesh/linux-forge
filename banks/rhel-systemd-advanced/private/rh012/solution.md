```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-blob.socket
[Unit]
Description=Socket blob
[Socket]
ListenStream=9411
[Install]
WantedBy=sockets.target
EOF
```
