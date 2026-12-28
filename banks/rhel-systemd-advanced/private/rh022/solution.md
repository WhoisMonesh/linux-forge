```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-cli.socket
[Unit]
Description=Socket cli
[Socket]
ListenStream=9421
[Install]
WantedBy=sockets.target
EOF
```
