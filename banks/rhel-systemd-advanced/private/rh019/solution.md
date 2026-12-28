```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-cert.socket
[Unit]
Description=Socket cert
[Socket]
ListenStream=9418
[Install]
WantedBy=sockets.target
EOF
```
