```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-cdn.socket
[Unit]
Description=Socket cdn
[Socket]
ListenStream=9417
[Install]
WantedBy=sockets.target
EOF
```
