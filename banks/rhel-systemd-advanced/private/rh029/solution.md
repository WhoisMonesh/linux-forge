```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-dns.socket
[Unit]
Description=Socket dns
[Socket]
ListenStream=9428
[Install]
WantedBy=sockets.target
EOF
```
