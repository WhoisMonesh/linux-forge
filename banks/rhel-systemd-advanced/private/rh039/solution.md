```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-flow.socket
[Unit]
Description=Socket flow
[Socket]
ListenStream=9438
[Install]
WantedBy=sockets.target
EOF
```
