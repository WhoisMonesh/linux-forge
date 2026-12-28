```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-ci.socket
[Unit]
Description=Socket ci
[Socket]
ListenStream=9420
[Install]
WantedBy=sockets.target
EOF
```
