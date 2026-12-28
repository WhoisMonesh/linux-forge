```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-etl.socket
[Unit]
Description=Socket etl
[Socket]
ListenStream=9431
[Install]
WantedBy=sockets.target
EOF
```
