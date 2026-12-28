```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-git.socket
[Unit]
Description=Socket git
[Socket]
ListenStream=9442
[Install]
WantedBy=sockets.target
EOF
```
